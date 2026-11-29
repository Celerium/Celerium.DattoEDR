function Get-DattoEDRPsaConfigurationNotePublishTypes {
<#
    .SYNOPSIS
        Calls the GET method of the /api/PsaConfiguration/notePublishTypes endpoint

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationNotePublishTypes cmdlet invokes the GET method of the /api/PsaConfiguration/notePublishTypes endpoint (Calls the /api/PsaConfiguration/notePublishTypes endpoint)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationNotePublishTypes

        Returns the result of the /api/PsaConfiguration/notePublishTypes endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/notePublishTypes

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationNotePublishTypes.html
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

        $ResourceUri = "/api/PsaConfiguration/notePublishTypes"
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
