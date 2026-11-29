function New-DattoEDRSearchResultsExportReport {
<#
    .SYNOPSIS
        schedules a scan for the location

    .DESCRIPTION
        The New-DattoEDRSearchResultsExportReport cmdlet invokes the POST method of the /api/SearchResults/exportReport endpoint (schedules a scan for the location)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - createdOn (string)
        - data (object)
        - id (string)
        - searchRequestId (string)
        - seqNo (number)

    .EXAMPLE
        New-DattoEDRSearchResultsExportReport -Data @{} -WhatIf

        Shows the POST request to the /api/SearchResults/exportReport endpoint without sending it

    .NOTES
        Endpoint : POST /api/SearchResults/exportReport

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SearchResult/New-DattoEDRSearchResultsExportReport.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true)]
        [object]$Data
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/api/SearchResults/exportReport"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
