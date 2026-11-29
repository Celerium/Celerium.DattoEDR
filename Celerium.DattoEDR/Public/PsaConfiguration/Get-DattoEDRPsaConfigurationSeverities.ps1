function Get-DattoEDRPsaConfigurationSeverities {
<#
    .SYNOPSIS
        Returns list of EDR severities

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationSeverities cmdlet invokes the GET method of the /api/PsaConfiguration/severities endpoint (Returns list of EDR severities)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationSeverities

        Returns the result of the /api/PsaConfiguration/severities endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/severities

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationSeverities.html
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

        $ResourceUri = "/api/PsaConfiguration/severities"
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
