function Invoke-DattoEDRRequest {
<#
    .SYNOPSIS
        Makes an API request to DattoEDR

    .DESCRIPTION
        The Invoke-DattoEDRRequest cmdlet invokes an API request to the DattoEDR API

        This is an internal function that is used by all public functions

        GET requests are read-only. Any request that is not a GET request (or a GET request that
        is marked as -Destructive) is a write request. Write requests are never retried

    .PARAMETER Method
        Defines the type of API method to use

        Allowed values:
        'GET', 'POST', 'PUT', 'PATCH', 'DELETE'

    .PARAMETER ResourceURI
        Defines the resource uri (url) path to use when creating the API call

        The path is appended to the base URI defined by Add-DattoEDRBaseURI

    .PARAMETER UriFilter
        Hashtable of query string parameters to append to the resource uri

        Arrays are sent as comma separated lists, dates are converted to UTC,
        and booleans are sent as lowercase true\false values

    .PARAMETER MultiValueParameter
        Defines the names of the UriFilter keys that must be sent as repeated
        key\value pairs instead of a comma separated list

    .PARAMETER Headers
        Hashtable of additional request headers

        The Authorization header cannot be overwritten

    .PARAMETER Data
        Optional object to send as the JSON request body

        A string is sent as is and must already be JSON, any other object is converted to JSON

    .PARAMETER AllResults
        Returns all items from an endpoint by paging through the results

        DattoEDR does not use a pagination cursor, the limit & skip properties of the filter query
        parameter are used instead. The filter is sent as JSON, any other property of the filter
        (where, order, include, fields) is kept. Ignored for write requests

        If the filter already defines a limit it is used as the page size

    .PARAMETER PageSize
        Defines how many items are requested by each page when -AllResults is used

        Default value: 1000

    .PARAMETER Destructive
        Marks a GET request as a write request, used by the few GET endpoints that change data

    .EXAMPLE
        Invoke-DattoEDRRequest -Method GET -ResourceURI '/api/Agents' -UriFilter @{ filter = @{ limit = 10 } }

        Invoke a rest method against the defined resource using the provided query parameters

    .EXAMPLE
        Invoke-DattoEDRRequest -ResourceURI '/api/Agents' -UriFilter @{ filter = @{ where = @{ hostname = 'Server01' } } } -AllResults

        Returns every agent that matches the filter by paging through the results

    .EXAMPLE
        Invoke-DattoEDRRequest -Method POST -ResourceURI '/api/Flags' -Data @{ name = 'Example' }

        Sends a write request with a JSON body

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Internal/Invoke-DattoEDRRequest.html
#>

    [CmdletBinding()]
    param (
        [Parameter()]
        [ValidateSet('GET', 'POST', 'PUT', 'PATCH', 'DELETE')]
        [string]$Method = 'GET',

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ResourceURI,

        [Parameter()]
        [hashtable]$UriFilter,

        [Parameter()]
        [string[]]$MultiValueParameter,

        [Parameter()]
        [hashtable]$Headers,

        [Parameter()]
        $Data,

        [Parameter()]
        [switch]$AllResults,

        [Parameter()]
        [ValidateRange(1, 10000)]
        [int]$PageSize = 1000,

        [Parameter()]
        [switch]$Destructive
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

        $IsWrite        = ($Method -ne 'GET') -or $Destructive
        $PageResults    = $AllResults -and -not $IsWrite

        $BaseUri = Get-DattoEDRBaseURI -WarningAction SilentlyContinue
        $ApiKey  = Get-DattoEDRAPIKey -AsPlainText -WarningAction SilentlyContinue
        if (-not $BaseUri -or -not $ApiKey) {
            throw "No authentication method or base uri found, please run Add-DattoEDRAPIKey & Add-DattoEDRBaseURI to continue"
        }

        # Windows PowerShell does not always negotiate TLS 1.2 by default
        if ($PSEdition -eq 'Desktop') {
            [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        }

        $RequestHeaders = @{}
        foreach ($Key in $Headers.Keys) { $RequestHeaders[$Key] = $Headers[$Key] }
        # The DattoEDR API (LoopBack) expects the raw access token, a "Bearer " prefix is rejected with a 401
        $RequestHeaders['Authorization']    = $ApiKey
        $RequestHeaders['Accept']           = 'application/json'

        $ResourceURI = '/' + $ResourceURI.TrimStart('/')

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $AllResponseData    = [System.Collections.Generic.List[object]]::new()
        $LastResponse       = $null
        $Page               = 1
        $MorePages          = $false

        $Filter = @{}
        foreach ($Key in $UriFilter.Keys) { $Filter[$Key] = $UriFilter[$Key] }

        # Paging uses the limit & skip properties of the filter query parameter
        if ($PageResults) {

            $PagingFilter   = [ordered]@{}
            $CurrentFilter  = $Filter['filter']
            if ($CurrentFilter -is [string] -and $CurrentFilter.Trim()) { $CurrentFilter = $CurrentFilter | ConvertFrom-Json }

            if ($CurrentFilter -is [System.Collections.IDictionary]) { foreach ($Key in $CurrentFilter.Keys) { $PagingFilter[$Key] = $CurrentFilter[$Key] } }
            elseif ($CurrentFilter) { foreach ($Property in $CurrentFilter.PSObject.Properties) { $PagingFilter[$Property.Name] = $Property.Value } }

            $PagingSize     = if ($PagingFilter['limit']) { [int]$PagingFilter['limit'] } else { $PageSize }
            $PagingSkip     = if ($PagingFilter['skip']) { [int]$PagingFilter['skip'] } else { 0 }
            $PagingFilter['limit'] = $PagingSize

        }

        do {

            if ($PageResults) {
                $PagingFilter['skip']   = $PagingSkip
                $Filter['filter']       = $PagingFilter
            }

            $QueryString    = ConvertTo-DattoEDRQueryString -UriFilter $Filter -MultiValueParameter $MultiValueParameter
            $TargetUri      = $BaseUri + $ResourceURI
            if ($QueryString) { $TargetUri = $TargetUri + '?' + $QueryString }

            $InvokeParams = @{
                Method          = $Method
                Uri             = $TargetUri
                Headers         = $RequestHeaders
                UserAgent       = $DattoEDRModuleUserAgent
                UseBasicParsing = $true
                ErrorAction     = 'Stop'
            }

            if ($PSBoundParameters.ContainsKey('Data')) {
                $InvokeParams.Body          = if ($Data -is [string]) { $Data } else { ConvertTo-Json -InputObject $Data -Depth $DattoEDRModuleJSONConversionDepth -Compress }
                $InvokeParams.ContentType   = 'application/json; charset=utf-8'
            }

            # Keeps the API token out of the debug variable
            $DebugParams = @{} + $InvokeParams
            $DebugParams.Headers = @{} + $RequestHeaders
            $DebugParams.Headers['Authorization'] = '*******'
            Set-Variable -Name $ParameterName -Value $DebugParams -Scope Global -Force -Confirm:$false

            $RetryCount = 0
            $RetryMax   = 3
            $Response   = $null
            $IsArray    = $false

            while ($null -eq $Response) {

                try {
                    $WebResponse = Invoke-WebRequest @InvokeParams

                    # Windows PowerShell decodes responses without a charset as ISO-8859-1
                    $Content        = [System.Text.Encoding]::UTF8.GetString($WebResponse.RawContentStream.ToArray())
                    $ContentType    = "$($WebResponse.Headers['Content-Type'])"

                    if ($ContentType -match 'json' -or $Content.TrimStart() -match '^[\{\[]') {
                        if ($Content.Trim()) { $Response = $Content | ConvertFrom-Json }

                        # An array with zero or one item is not returned as an array when it is converted from JSON
                        if ($Content.TrimStart().StartsWith('[')) {
                            $IsArray    = $true
                            $Response   = @($Response | Where-Object { $null -ne $_ })
                        }
                    }
                    else { $Response = $Content }

                    if ($null -eq $Response -or ($Response -is [string] -and -not $Response.Trim())) { $Response = [PSCustomObject]@{} }
                }
                catch {

                    $ErrorRecord    = $_
                    $StatusCode     = $null
                    $RetryAfter     = $null

                    if ($ErrorRecord.Exception.Response) {
                        $StatusCode = [int]$ErrorRecord.Exception.Response.StatusCode
                        try {
                            $ResponseHeaders = $ErrorRecord.Exception.Response.Headers
                            if ($ResponseHeaders.GetType().Name -eq 'HttpResponseHeaders') {
                                if ($ResponseHeaders.RetryAfter.Delta) { $RetryAfter = [int]$ResponseHeaders.RetryAfter.Delta.TotalSeconds }
                            }
                            elseif ($ResponseHeaders['Retry-After']) { $RetryAfter = [int]$ResponseHeaders['Retry-After'] }
                        }
                        catch { Write-Verbose "[ $FunctionName ] - Unable to read the Retry-After header" }
                    }

                    # Prefer the error detail returned by the API
                    $Detail = $ErrorRecord.Exception.Message
                    if ($ErrorRecord.ErrorDetails.Message) {
                        try {
                            $ApiError = $ErrorRecord.ErrorDetails.Message | ConvertFrom-Json -ErrorAction Stop
                            if ($ApiError.error.message)    { $Detail = "$($ApiError.error.message)" }
                            elseif ($ApiError.message)      { $Detail = "$($ApiError.message)" }
                            elseif ($ApiError.error)        { $Detail = "$($ApiError.error)" }
                            else                            { $Detail = $ErrorRecord.ErrorDetails.Message }
                        }
                        catch { $Detail = $ErrorRecord.ErrorDetails.Message }
                    }

                    # A write request is never sent again because it could be applied twice
                    $Retryable = (-not $IsWrite) -and ( ( $null -eq $StatusCode ) -or ( $StatusCode -in 429, 502, 503, 504 ) )

                    if (-not $Retryable) {
                        Write-Warning 'The [ Invoke_DattoEDRRequest_Parameters & CmdletName_Parameters ] variables can provide extra details'
                        switch ($StatusCode) {
                            401     { throw "Invoke-DattoEDRRequest : [ 401 ] Unauthorized, verify the API token - [ $ResourceURI ]" }
                            403     { throw "Invoke-DattoEDRRequest : [ 403 ] Forbidden, the API token is missing permissions - [ $ResourceURI ]" }
                            404     { throw "Invoke-DattoEDRRequest : [ 404 ] URI not found - [ $ResourceURI ]" }
                            default { throw "Invoke-DattoEDRRequest : [ $StatusCode ] $Detail - [ $ResourceURI ]" }
                        }
                    }

                    $RetryCount++
                    if ($RetryCount -ge $RetryMax) {
                        throw "Invoke-DattoEDRRequest : Maximum retry attempts reached [ $RetryCount/$RetryMax ] - [ $StatusCode ] $Detail - [ $ResourceURI ]"
                    }

                    $WaitTime = [Math]::Min( [Math]::Pow(2, $RetryCount) + (Get-Random -Minimum 0 -Maximum 5), 60 )
                    if ($RetryAfter) { $WaitTime = [Math]::Min($RetryAfter, 120) }

                    Write-Warning "Invoke-DattoEDRRequest : [ $StatusCode ] Retrying request [ $ResourceURI ] in [ $WaitTime ] seconds - Attempt [ $RetryCount/$RetryMax ]"
                    Start-Sleep -Seconds $WaitTime

                }

            }

            $LastResponse   = $Response
            $MorePages      = $false

            if ($PageResults -and $IsArray) {

                Write-Verbose "[ $FunctionName ] - Processing page [ $Page ]"
                $AllResponseData.AddRange([object[]]@($Response))

                # A full page means that there might be more items
                if (@($Response).Count -ge $PagingSize) {
                    $PagingSkip += @($Response).Count
                    $MorePages  = $true
                    $Page++
                }

            }

        } while ($MorePages)

        if ($PageResults -and $LastResponse -is [array]) { return $AllResponseData.ToArray() }

        return $LastResponse

    }

    end {}

}
