function Get-DattoEDRPsaConfigurationNoteTypes {
<#
    .SYNOPSIS
        Calls the GET method of the /api/PsaConfiguration/noteTypes endpoint

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationNoteTypes cmdlet invokes the GET method of the /api/PsaConfiguration/noteTypes endpoint (Calls the /api/PsaConfiguration/noteTypes endpoint)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationNoteTypes

        Returns the result of the /api/PsaConfiguration/noteTypes endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/noteTypes

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationNoteTypes.html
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

        $ResourceUri = "/api/PsaConfiguration/noteTypes"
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
