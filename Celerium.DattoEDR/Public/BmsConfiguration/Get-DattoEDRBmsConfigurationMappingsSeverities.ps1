function Get-DattoEDRBmsConfigurationMappingsSeverities {
<#
    .SYNOPSIS
        Calls the GET method of the /api/BmsConfiguration/mappings/severities endpoint

    .DESCRIPTION
        The Get-DattoEDRBmsConfigurationMappingsSeverities cmdlet invokes the GET method of the /api/BmsConfiguration/mappings/severities endpoint (Calls the /api/BmsConfiguration/mappings/severities endpoint)

    .EXAMPLE
        Get-DattoEDRBmsConfigurationMappingsSeverities

        Returns the result of the /api/BmsConfiguration/mappings/severities endpoint

    .NOTES
        Endpoint : GET /api/BmsConfiguration/mappings/severities

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BmsConfiguration/Get-DattoEDRBmsConfigurationMappingsSeverities.html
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

        $ResourceUri = "/api/BmsConfiguration/mappings/severities"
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
