function Get-DattoEDRAgentDetailsOrganization {
<#
    .SYNOPSIS
        Fetches belongsTo relation organization

    .DESCRIPTION
        The Get-DattoEDRAgentDetailsOrganization cmdlet invokes the GET method of the /api/AgentDetails/{id}/organization endpoint (Fetches belongsTo relation organization)

    .PARAMETER Id
        AgentDetail id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRAgentDetailsOrganization -Id '1234567890'

        Returns the result of the /api/AgentDetails/{id}/organization endpoint

    .NOTES
        Endpoint : GET /api/AgentDetails/{id}/organization

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentDetail/Get-DattoEDRAgentDetailsOrganization.html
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

        $ResourceUri = "/api/AgentDetails/$([System.Uri]::EscapeDataString($Id))/organization"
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
