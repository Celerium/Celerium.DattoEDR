function Get-DattoEDRPsaConfigurationMappingsAlerts {
<#
    .SYNOPSIS
        Calls the GET method of the /api/PsaConfiguration/mappings/alerts endpoint

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationMappingsAlerts cmdlet invokes the GET method of the /api/PsaConfiguration/mappings/alerts endpoint (Calls the /api/PsaConfiguration/mappings/alerts endpoint)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationMappingsAlerts

        Returns the result of the /api/PsaConfiguration/mappings/alerts endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/mappings/alerts

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationMappingsAlerts.html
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

        $ResourceUri = "/api/PsaConfiguration/mappings/alerts"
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
