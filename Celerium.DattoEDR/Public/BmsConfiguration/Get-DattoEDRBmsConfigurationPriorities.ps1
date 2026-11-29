function Get-DattoEDRBmsConfigurationPriorities {
<#
    .SYNOPSIS
        Returns list of BMS priorities

    .DESCRIPTION
        The Get-DattoEDRBmsConfigurationPriorities cmdlet invokes the GET method of the /api/BmsConfiguration/priorities endpoint (Returns list of BMS priorities)

    .EXAMPLE
        Get-DattoEDRBmsConfigurationPriorities

        Returns the result of the /api/BmsConfiguration/priorities endpoint

    .NOTES
        Endpoint : GET /api/BmsConfiguration/priorities

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BmsConfiguration/Get-DattoEDRBmsConfigurationPriorities.html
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

        $ResourceUri = "/api/BmsConfiguration/priorities"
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
