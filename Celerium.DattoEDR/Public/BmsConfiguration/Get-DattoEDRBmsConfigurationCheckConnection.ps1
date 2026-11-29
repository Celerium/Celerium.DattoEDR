function Get-DattoEDRBmsConfigurationCheckConnection {
<#
    .SYNOPSIS
        Test BMI connection with current configuration

    .DESCRIPTION
        The Get-DattoEDRBmsConfigurationCheckConnection cmdlet invokes the GET method of the /api/BmsConfiguration/checkConnection endpoint (Test BMI connection with current configuration)

    .EXAMPLE
        Get-DattoEDRBmsConfigurationCheckConnection

        Returns the result of the /api/BmsConfiguration/checkConnection endpoint

    .NOTES
        Endpoint : GET /api/BmsConfiguration/checkConnection

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BmsConfiguration/Get-DattoEDRBmsConfigurationCheckConnection.html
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

        $ResourceUri = "/api/BmsConfiguration/checkConnection"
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
