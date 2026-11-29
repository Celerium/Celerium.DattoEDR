function Get-DattoEDRSettingsAvFileSubmissionEnabledSetting {
<#
    .SYNOPSIS
        Calls the GET method of the /api/Settings/getAvFileSubmissionEnabledSetting endpoint

    .DESCRIPTION
        The Get-DattoEDRSettingsAvFileSubmissionEnabledSetting cmdlet invokes the GET method of the /api/Settings/getAvFileSubmissionEnabledSetting endpoint (Calls the /api/Settings/getAvFileSubmissionEnabledSetting endpoint)

    .EXAMPLE
        Get-DattoEDRSettingsAvFileSubmissionEnabledSetting

        Returns the result of the /api/Settings/getAvFileSubmissionEnabledSetting endpoint

    .NOTES
        Endpoint : GET /api/Settings/getAvFileSubmissionEnabledSetting

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsAvFileSubmissionEnabledSetting.html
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

        $ResourceUri = "/api/Settings/getAvFileSubmissionEnabledSetting"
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
