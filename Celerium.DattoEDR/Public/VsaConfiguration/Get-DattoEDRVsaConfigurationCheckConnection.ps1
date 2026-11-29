function Get-DattoEDRVsaConfigurationCheckConnection {
<#
    .SYNOPSIS
        Test PSA connection with current configuration

    .DESCRIPTION
        The Get-DattoEDRVsaConfigurationCheckConnection cmdlet invokes the GET method of the /api/VsaConfiguration/checkConnection endpoint (Test PSA connection with current configuration)

    .EXAMPLE
        Get-DattoEDRVsaConfigurationCheckConnection

        Returns the result of the /api/VsaConfiguration/checkConnection endpoint

    .NOTES
        Endpoint : GET /api/VsaConfiguration/checkConnection

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/VsaConfiguration/Get-DattoEDRVsaConfigurationCheckConnection.html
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

        $ResourceUri = "/api/VsaConfiguration/checkConnection"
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
