function Get-DattoEDRPsaConfigurationCheckConfig {
<#
    .SYNOPSIS
        Checks current PSA configuration whether it is complete

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationCheckConfig cmdlet invokes the GET method of the /api/PsaConfiguration/checkConfig endpoint (Checks current PSA configuration whether it is complete)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationCheckConfig

        Returns the result of the /api/PsaConfiguration/checkConfig endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/checkConfig

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationCheckConfig.html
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

        $ResourceUri = "/api/PsaConfiguration/checkConfig"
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
