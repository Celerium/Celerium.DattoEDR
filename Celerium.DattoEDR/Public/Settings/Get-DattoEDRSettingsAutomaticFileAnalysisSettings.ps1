function Get-DattoEDRSettingsAutomaticFileAnalysisSettings {
<#
    .SYNOPSIS
        retrieves automatic file analysis settings

    .DESCRIPTION
        The Get-DattoEDRSettingsAutomaticFileAnalysisSettings cmdlet invokes the GET method of the /api/Settings/getAutomaticFileAnalysisSettings endpoint (retrieves automatic file analysis settings)

    .EXAMPLE
        Get-DattoEDRSettingsAutomaticFileAnalysisSettings

        Returns the result of the /api/Settings/getAutomaticFileAnalysisSettings endpoint

    .NOTES
        Endpoint : GET /api/Settings/getAutomaticFileAnalysisSettings

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsAutomaticFileAnalysisSettings.html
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

        $ResourceUri = "/api/Settings/getAutomaticFileAnalysisSettings"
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
