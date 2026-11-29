function Get-DattoEDRPsaConfigurationAccounts {
<#
    .SYNOPSIS
        Calls the GET method of the /api/PsaConfiguration/accounts endpoint

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationAccounts cmdlet invokes the GET method of the /api/PsaConfiguration/accounts endpoint (Calls the /api/PsaConfiguration/accounts endpoint)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationAccounts

        Returns the result of the /api/PsaConfiguration/accounts endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/accounts

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationAccounts.html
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

        $ResourceUri = "/api/PsaConfiguration/accounts"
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
