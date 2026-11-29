function Get-DattoEDRAlertsAllAgentpolicyassignments {
<#
    .SYNOPSIS
        Queries agentpolicyassignments of AlertAll / Find a related item by id for agentpolicyassignments

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRAlertsAllAgentpolicyassignments cmdlet invokes the GET method of the /api/alertsAll/{id}/agentpolicyassignments endpoint (Queries agentpolicyassignments of AlertAll)

        Parameter set [ ById ] - The Get-DattoEDRAlertsAllAgentpolicyassignments cmdlet invokes the GET method of the /api/alertsAll/{id}/agentpolicyassignments/{fk} endpoint (Find a related item by id for agentpolicyassignments)

    .PARAMETER Id
        AlertAll id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for agentpolicyassignments

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRAlertsAllAgentpolicyassignments -Id '1234567890'

        Returns the result of the /api/alertsAll/{id}/agentpolicyassignments endpoint

    .EXAMPLE
        Get-DattoEDRAlertsAllAgentpolicyassignments -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/alertsAll/{id}/agentpolicyassignments endpoint

    .EXAMPLE
        Get-DattoEDRAlertsAllAgentpolicyassignments -Id '1234567890' -AllResults

        Returns every item from the /api/alertsAll/{id}/agentpolicyassignments endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRAlertsAllAgentpolicyassignments -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/alertsAll/{id}/agentpolicyassignments/{fk} endpoint

    .NOTES
        Endpoint : GET /api/alertsAll/{id}/agentpolicyassignments
        Endpoint : GET /api/alertsAll/{id}/agentpolicyassignments/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertAll/Get-DattoEDRAlertsAllAgentpolicyassignments.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRAlertsAllAgentpolicyassignmentsById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'List')]
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$Fk,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [object]$Filter,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [switch]$AllResults
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/api/alertsAll/$([System.Uri]::EscapeDataString($Id))/agentpolicyassignments/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/alertsAll/$([System.Uri]::EscapeDataString($Id))/agentpolicyassignments"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'
            }
        }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-DattoEDRRequest @InvokeParams

    }

    end {}

}
