function Get-DattoEDRSettingsRemoveInactiveAgents {
<#
    .SYNOPSIS
        retrieves RemoveInactiveAgents setting

    .DESCRIPTION
        The Get-DattoEDRSettingsRemoveInactiveAgents cmdlet invokes the GET method of the /api/Settings/getRemoveInactiveAgents endpoint (retrieves RemoveInactiveAgents setting)

    .EXAMPLE
        Get-DattoEDRSettingsRemoveInactiveAgents

        Returns the result of the /api/Settings/getRemoveInactiveAgents endpoint

    .NOTES
        Endpoint : GET /api/Settings/getRemoveInactiveAgents

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsRemoveInactiveAgents.html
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

        $ResourceUri = "/api/Settings/getRemoveInactiveAgents"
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
