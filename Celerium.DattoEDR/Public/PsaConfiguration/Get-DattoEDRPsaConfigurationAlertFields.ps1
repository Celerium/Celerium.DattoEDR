function Get-DattoEDRPsaConfigurationAlertFields {
<#
    .SYNOPSIS
        Calls the GET method of the /api/PsaConfiguration/alertFields endpoint

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationAlertFields cmdlet invokes the GET method of the /api/PsaConfiguration/alertFields endpoint (Calls the /api/PsaConfiguration/alertFields endpoint)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationAlertFields

        Returns the result of the /api/PsaConfiguration/alertFields endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/alertFields

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationAlertFields.html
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

        $ResourceUri = "/api/PsaConfiguration/alertFields"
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
