function Get-DattoEDRBmsConfigurationAccounttypes {
<#
    .SYNOPSIS
        Calls the GET method of the /api/BmsConfiguration/accounttypes endpoint

    .DESCRIPTION
        The Get-DattoEDRBmsConfigurationAccounttypes cmdlet invokes the GET method of the /api/BmsConfiguration/accounttypes endpoint (Calls the /api/BmsConfiguration/accounttypes endpoint)

    .EXAMPLE
        Get-DattoEDRBmsConfigurationAccounttypes

        Returns the result of the /api/BmsConfiguration/accounttypes endpoint

    .NOTES
        Endpoint : GET /api/BmsConfiguration/accounttypes

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BmsConfiguration/Get-DattoEDRBmsConfigurationAccounttypes.html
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

        $ResourceUri = "/api/BmsConfiguration/accounttypes"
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
