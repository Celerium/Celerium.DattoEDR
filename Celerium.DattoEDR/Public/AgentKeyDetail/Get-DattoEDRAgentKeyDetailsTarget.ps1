function Get-DattoEDRAgentKeyDetailsTarget {
<#
    .SYNOPSIS
        Fetches belongsTo relation target

    .DESCRIPTION
        The Get-DattoEDRAgentKeyDetailsTarget cmdlet invokes the GET method of the /api/AgentKeyDetails/{id}/target endpoint (Fetches belongsTo relation target)

    .PARAMETER Id
        AgentKeyDetail id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRAgentKeyDetailsTarget -Id '1234567890'

        Returns the result of the /api/AgentKeyDetails/{id}/target endpoint

    .NOTES
        Endpoint : GET /api/AgentKeyDetails/{id}/target

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentKeyDetail/Get-DattoEDRAgentKeyDetailsTarget.html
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

        $ResourceUri = "/api/AgentKeyDetails/$([System.Uri]::EscapeDataString($Id))/target"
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
