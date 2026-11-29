function Get-DattoEDRBmsConfigurationConfig {
<#
    .SYNOPSIS
        Fetches BMI configuration

    .DESCRIPTION
        The Get-DattoEDRBmsConfigurationConfig cmdlet invokes the GET method of the /api/BmsConfiguration/config endpoint (Fetches BMI configuration)

    .EXAMPLE
        Get-DattoEDRBmsConfigurationConfig

        Returns the result of the /api/BmsConfiguration/config endpoint

    .NOTES
        Endpoint : GET /api/BmsConfiguration/config

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BmsConfiguration/Get-DattoEDRBmsConfigurationConfig.html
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

        $ResourceUri = "/api/BmsConfiguration/config"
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
