function Get-DattoEDRBmsConfigurationCheckConfig {
<#
    .SYNOPSIS
        Checks current BMI configuration whether it is complete

    .DESCRIPTION
        The Get-DattoEDRBmsConfigurationCheckConfig cmdlet invokes the GET method of the /api/BmsConfiguration/checkConfig endpoint (Checks current BMI configuration whether it is complete)

    .EXAMPLE
        Get-DattoEDRBmsConfigurationCheckConfig

        Returns the result of the /api/BmsConfiguration/checkConfig endpoint

    .NOTES
        Endpoint : GET /api/BmsConfiguration/checkConfig

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BmsConfiguration/Get-DattoEDRBmsConfigurationCheckConfig.html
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

        $ResourceUri = "/api/BmsConfiguration/checkConfig"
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
