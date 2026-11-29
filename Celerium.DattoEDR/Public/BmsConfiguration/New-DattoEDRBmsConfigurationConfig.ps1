function New-DattoEDRBmsConfigurationConfig {
<#
    .SYNOPSIS
        Calls the POST method of the /api/BmsConfiguration/config endpoint

    .DESCRIPTION
        The New-DattoEDRBmsConfigurationConfig cmdlet invokes the POST method of the /api/BmsConfiguration/config endpoint (Calls the /api/BmsConfiguration/config endpoint)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - companyname (string)
        - enabled (boolean)
        - id (number)
        - issueTypeId (number)
        - password (string)
        - queueId (number)
        - servername (string)
        - severities (array)
        - sourceTypes (array)
        - username (string)

    .EXAMPLE
        New-DattoEDRBmsConfigurationConfig -Data @{} -WhatIf

        Shows the POST request to the /api/BmsConfiguration/config endpoint without sending it

    .NOTES
        Endpoint : POST /api/BmsConfiguration/config

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BmsConfiguration/New-DattoEDRBmsConfigurationConfig.html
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

        $ResourceUri = "/api/BmsConfiguration/config"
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
