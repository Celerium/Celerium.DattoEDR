function Get-DattoEDRPulsewayConfigurationCheckConnection {
<#
    .SYNOPSIS
        Test PSA connection with current configuration

    .DESCRIPTION
        The Get-DattoEDRPulsewayConfigurationCheckConnection cmdlet invokes the GET method of the /api/PulsewayConfiguration/checkConnection endpoint (Test PSA connection with current configuration)

    .EXAMPLE
        Get-DattoEDRPulsewayConfigurationCheckConnection

        Returns the result of the /api/PulsewayConfiguration/checkConnection endpoint

    .NOTES
        Endpoint : GET /api/PulsewayConfiguration/checkConnection

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PulsewayConfiguration/Get-DattoEDRPulsewayConfigurationCheckConnection.html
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

        $ResourceUri = "/api/PulsewayConfiguration/checkConnection"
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
