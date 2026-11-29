function Get-DattoEDRAlertsAllAgentpolicyassignmentsCount {
<#
    .SYNOPSIS
        Counts agentpolicyassignments of AlertAll

    .DESCRIPTION
        The Get-DattoEDRAlertsAllAgentpolicyassignmentsCount cmdlet invokes the GET method of the /api/alertsAll/{id}/agentpolicyassignments/count endpoint (Counts agentpolicyassignments of AlertAll)

    .PARAMETER Id
        AlertAll id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRAlertsAllAgentpolicyassignmentsCount -Id '1234567890'

        Returns the result of the /api/alertsAll/{id}/agentpolicyassignments/count endpoint

    .NOTES
        Endpoint : GET /api/alertsAll/{id}/agentpolicyassignments/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertAll/Get-DattoEDRAlertsAllAgentpolicyassignmentsCount.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/alertsAll/$([System.Uri]::EscapeDataString($Id))/agentpolicyassignments/count"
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
