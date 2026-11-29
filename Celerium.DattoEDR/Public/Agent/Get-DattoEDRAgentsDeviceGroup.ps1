function Get-DattoEDRAgentsDeviceGroup {
<#
    .SYNOPSIS
        Fetches hasOne relation deviceGroup

    .DESCRIPTION
        The Get-DattoEDRAgentsDeviceGroup cmdlet invokes the GET method of the /api/Agents/{id}/deviceGroup endpoint (Fetches hasOne relation deviceGroup)

    .PARAMETER Id
        Agent id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRAgentsDeviceGroup -Id '1234567890'

        Returns the result of the /api/Agents/{id}/deviceGroup endpoint

    .NOTES
        Endpoint : GET /api/Agents/{id}/deviceGroup

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsDeviceGroup.html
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

        $ResourceUri = "/api/Agents/$([System.Uri]::EscapeDataString($Id))/deviceGroup"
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
