function Get-DattoEDRSettingsGetverboseLoggingEnabled {
<#
    .SYNOPSIS
        returns if verbose logging feature is enabled or not

    .DESCRIPTION
        The Get-DattoEDRSettingsGetverboseLoggingEnabled cmdlet invokes the GET method of the /api/Settings/getverboseLoggingEnabled endpoint (returns if verbose logging feature is enabled or not)

    .EXAMPLE
        Get-DattoEDRSettingsGetverboseLoggingEnabled

        Returns the result of the /api/Settings/getverboseLoggingEnabled endpoint

    .NOTES
        Endpoint : GET /api/Settings/getverboseLoggingEnabled

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsGetverboseLoggingEnabled.html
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

        $ResourceUri = "/api/Settings/getverboseLoggingEnabled"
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
