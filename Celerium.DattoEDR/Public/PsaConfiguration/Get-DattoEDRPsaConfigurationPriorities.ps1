function Get-DattoEDRPsaConfigurationPriorities {
<#
    .SYNOPSIS
        Returns list of PSA priorities

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationPriorities cmdlet invokes the GET method of the /api/PsaConfiguration/priorities endpoint (Returns list of PSA priorities)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationPriorities

        Returns the result of the /api/PsaConfiguration/priorities endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/priorities

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationPriorities.html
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

        $ResourceUri = "/api/PsaConfiguration/priorities"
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
