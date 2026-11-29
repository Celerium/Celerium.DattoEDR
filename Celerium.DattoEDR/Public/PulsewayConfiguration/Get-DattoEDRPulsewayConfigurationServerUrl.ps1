function Get-DattoEDRPulsewayConfigurationServerUrl {
<#
    .SYNOPSIS
        Fetches PULSEWAY server domain

    .DESCRIPTION
        The Get-DattoEDRPulsewayConfigurationServerUrl cmdlet invokes the GET method of the /api/PulsewayConfiguration/serverUrl endpoint (Fetches PULSEWAY server domain)

    .EXAMPLE
        Get-DattoEDRPulsewayConfigurationServerUrl

        Returns the result of the /api/PulsewayConfiguration/serverUrl endpoint

    .NOTES
        Endpoint : GET /api/PulsewayConfiguration/serverUrl

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PulsewayConfiguration/Get-DattoEDRPulsewayConfigurationServerUrl.html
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

        $ResourceUri = "/api/PulsewayConfiguration/serverUrl"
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
