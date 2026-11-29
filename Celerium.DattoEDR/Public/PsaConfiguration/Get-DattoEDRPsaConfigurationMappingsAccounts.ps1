function Get-DattoEDRPsaConfigurationMappingsAccounts {
<#
    .SYNOPSIS
        Calls the GET method of the /api/PsaConfiguration/mappings/accounts endpoint

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationMappingsAccounts cmdlet invokes the GET method of the /api/PsaConfiguration/mappings/accounts endpoint (Calls the /api/PsaConfiguration/mappings/accounts endpoint)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationMappingsAccounts

        Returns the result of the /api/PsaConfiguration/mappings/accounts endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/mappings/accounts

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationMappingsAccounts.html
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

        $ResourceUri = "/api/PsaConfiguration/mappings/accounts"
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
