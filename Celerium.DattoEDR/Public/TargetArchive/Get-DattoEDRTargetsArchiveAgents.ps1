function Get-DattoEDRTargetsArchiveAgents {
<#
    .SYNOPSIS
        Queries agents of TargetArchive / Find a related item by id for agents

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRTargetsArchiveAgents cmdlet invokes the GET method of the /api/TargetsArchive/{id}/agents endpoint (Queries agents of TargetArchive)

        Parameter set [ ById ] - The Get-DattoEDRTargetsArchiveAgents cmdlet invokes the GET method of the /api/TargetsArchive/{id}/agents/{fk} endpoint (Find a related item by id for agents)

    .PARAMETER Id
        TargetArchive id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for agents

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRTargetsArchiveAgents -Id '1234567890'

        Returns the result of the /api/TargetsArchive/{id}/agents endpoint

    .EXAMPLE
        Get-DattoEDRTargetsArchiveAgents -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/TargetsArchive/{id}/agents endpoint

    .EXAMPLE
        Get-DattoEDRTargetsArchiveAgents -Id '1234567890' -AllResults

        Returns every item from the /api/TargetsArchive/{id}/agents endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRTargetsArchiveAgents -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/TargetsArchive/{id}/agents/{fk} endpoint

    .NOTES
        Endpoint : GET /api/TargetsArchive/{id}/agents
        Endpoint : GET /api/TargetsArchive/{id}/agents/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/TargetArchive/Get-DattoEDRTargetsArchiveAgents.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRTargetsArchiveAgentsById')]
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
                $ResourceUri = "/api/TargetsArchive/$([System.Uri]::EscapeDataString($Id))/agents/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/TargetsArchive/$([System.Uri]::EscapeDataString($Id))/agents"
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
