function New-DattoEDRBmsConfigurationMappingsAccounts {
<#
    .SYNOPSIS
        Calls the POST method of the /api/BmsConfiguration/mappings/accounts endpoint

    .DESCRIPTION
        The New-DattoEDRBmsConfigurationMappingsAccounts cmdlet invokes the POST method of the /api/BmsConfiguration/mappings/accounts endpoint (Calls the /api/BmsConfiguration/mappings/accounts endpoint)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDRBmsConfigurationMappingsAccounts -Data @{} -WhatIf

        Shows the POST request to the /api/BmsConfiguration/mappings/accounts endpoint without sending it

    .NOTES
        Endpoint : POST /api/BmsConfiguration/mappings/accounts

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BmsConfiguration/New-DattoEDRBmsConfigurationMappingsAccounts.html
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

        $ResourceUri = "/api/BmsConfiguration/mappings/accounts"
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
