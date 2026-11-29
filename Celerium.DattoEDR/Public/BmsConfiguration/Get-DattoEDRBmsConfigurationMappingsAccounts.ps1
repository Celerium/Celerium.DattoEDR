function Get-DattoEDRBmsConfigurationMappingsAccounts {
<#
    .SYNOPSIS
        Calls the GET method of the /api/BmsConfiguration/mappings/accounts endpoint

    .DESCRIPTION
        The Get-DattoEDRBmsConfigurationMappingsAccounts cmdlet invokes the GET method of the /api/BmsConfiguration/mappings/accounts endpoint (Calls the /api/BmsConfiguration/mappings/accounts endpoint)

    .EXAMPLE
        Get-DattoEDRBmsConfigurationMappingsAccounts

        Returns the result of the /api/BmsConfiguration/mappings/accounts endpoint

    .NOTES
        Endpoint : GET /api/BmsConfiguration/mappings/accounts

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BmsConfiguration/Get-DattoEDRBmsConfigurationMappingsAccounts.html
#>

    [CmdletBinding()]
    param (

    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/BmsConfiguration/mappings/accounts"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-DattoEDRRequest @InvokeParams

    }

    end {}

}
