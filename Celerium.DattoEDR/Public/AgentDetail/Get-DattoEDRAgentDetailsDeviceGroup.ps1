function Get-DattoEDRAgentDetailsDeviceGroup {
<#
    .SYNOPSIS
        Fetches hasOne relation deviceGroup

    .DESCRIPTION
        The Get-DattoEDRAgentDetailsDeviceGroup cmdlet invokes the GET method of the /api/AgentDetails/{id}/deviceGroup endpoint (Fetches hasOne relation deviceGroup)

    .PARAMETER Id
        AgentDetail id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRAgentDetailsDeviceGroup -Id '1234567890'

        Returns the result of the /api/AgentDetails/{id}/deviceGroup endpoint

    .NOTES
        Endpoint : GET /api/AgentDetails/{id}/deviceGroup

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentDetail/Get-DattoEDRAgentDetailsDeviceGroup.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [bool]$Refresh
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/AgentDetails/$([System.Uri]::EscapeDataString($Id))/deviceGroup"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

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
