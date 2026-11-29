function Get-DattoEDRPsaConfigurationCheckConnection {
<#
    .SYNOPSIS
        Test PSA connection with current configuration

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationCheckConnection cmdlet invokes the GET method of the /api/PsaConfiguration/checkConnection endpoint (Test PSA connection with current configuration)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationCheckConnection

        Returns the result of the /api/PsaConfiguration/checkConnection endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/checkConnection

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationCheckConnection.html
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

        $ResourceUri = "/api/PsaConfiguration/checkConnection"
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
