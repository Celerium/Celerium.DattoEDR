function Get-DattoEDRAgentDetailsLocation {
<#
    .SYNOPSIS
        Fetches belongsTo relation location

    .DESCRIPTION
        The Get-DattoEDRAgentDetailsLocation cmdlet invokes the GET method of the /api/AgentDetails/{id}/location endpoint (Fetches belongsTo relation location)

    .PARAMETER Id
        AgentDetail id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRAgentDetailsLocation -Id '1234567890'

        Returns the result of the /api/AgentDetails/{id}/location endpoint

    .NOTES
        Endpoint : GET /api/AgentDetails/{id}/location

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentDetail/Get-DattoEDRAgentDetailsLocation.html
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

        $ResourceUri = "/api/AgentDetails/$([System.Uri]::EscapeDataString($Id))/location"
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
