function Get-DattoEDRPsaConfigurationMappingsSeverities {
<#
    .SYNOPSIS
        Calls the GET method of the /api/PsaConfiguration/mappings/severities endpoint

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationMappingsSeverities cmdlet invokes the GET method of the /api/PsaConfiguration/mappings/severities endpoint (Calls the /api/PsaConfiguration/mappings/severities endpoint)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationMappingsSeverities

        Returns the result of the /api/PsaConfiguration/mappings/severities endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/mappings/severities

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationMappingsSeverities.html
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

        $ResourceUri = "/api/PsaConfiguration/mappings/severities"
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
