function Set-DattoEDRUsersPut {
<#
    .SYNOPSIS
        Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

    .DESCRIPTION
        Parameter set [ List ] - The Set-DattoEDRUsersPut cmdlet invokes the PUT method of the /api/users endpoint (Replace an existing model instance or insert a new one into the data source)

        Parameter set [ ById ] - The Set-DattoEDRUsersPut cmdlet invokes the PUT method of the /api/users/{id} endpoint (Replace attributes for a model instance and persist it into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

        Body properties:
        - challenges (string)
        - created (string)
        - credentials (string)
        - deleted (boolean)
        - email (string)
        - emailVerified (boolean)
        - enabled (boolean)
        - excludeK1Enforcement (boolean)
        - id (string)
        - lastLogin (string)
        - lastupdated (string)
        - metadata (object)
        - oAuthId (string)
        - realm (string)
        - status (string)
        - username (string)
        - verificationtoken (string)

    .PARAMETER Id
        Model id

    .EXAMPLE
        Set-DattoEDRUsersPut -Data @{} -WhatIf

        Shows the PUT request to the /api/users endpoint without sending it

    .EXAMPLE
        Set-DattoEDRUsersPut -Id '1234567890' -Data @{} -WhatIf

        Shows the PUT request to the /api/users/{id} endpoint without sending it

    .NOTES
        Endpoint : PUT /api/users
        Endpoint : PUT /api/users/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Set-DattoEDRUsersPut.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-DattoEDRUsersById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, ParameterSetName = 'List')]
        [Parameter(Mandatory = $true, ParameterSetName = 'ById')]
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

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
            default {
                $ResourceUri = "/api/users"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
        }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
