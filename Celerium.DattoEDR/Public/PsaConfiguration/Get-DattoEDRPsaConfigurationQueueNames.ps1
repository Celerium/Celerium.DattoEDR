function Get-DattoEDRPsaConfigurationQueueNames {
<#
    .SYNOPSIS
        Calls the GET method of the /api/PsaConfiguration/queueNames endpoint

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationQueueNames cmdlet invokes the GET method of the /api/PsaConfiguration/queueNames endpoint (Calls the /api/PsaConfiguration/queueNames endpoint)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationQueueNames

        Returns the result of the /api/PsaConfiguration/queueNames endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/queueNames

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationQueueNames.html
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

        $ResourceUri = "/api/PsaConfiguration/queueNames"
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
