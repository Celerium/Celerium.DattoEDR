function Get-DattoEDRPulsewayConfigurationConfig {
<#
    .SYNOPSIS
        Fetches PULSEWAY configuration

    .DESCRIPTION
        The Get-DattoEDRPulsewayConfigurationConfig cmdlet invokes the GET method of the /api/PulsewayConfiguration/config endpoint (Fetches PULSEWAY configuration)

    .EXAMPLE
        Get-DattoEDRPulsewayConfigurationConfig

        Returns the result of the /api/PulsewayConfiguration/config endpoint

    .NOTES
        Endpoint : GET /api/PulsewayConfiguration/config

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PulsewayConfiguration/Get-DattoEDRPulsewayConfigurationConfig.html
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

        $ResourceUri = "/api/PulsewayConfiguration/config"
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
