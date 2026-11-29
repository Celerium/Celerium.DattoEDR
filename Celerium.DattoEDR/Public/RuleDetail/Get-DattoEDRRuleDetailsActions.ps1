function Get-DattoEDRRuleDetailsActions {
<#
    .SYNOPSIS
        Queries actions of RuleDetail / Find a related item by id for actions

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRRuleDetailsActions cmdlet invokes the GET method of the /api/RuleDetails/{id}/actions endpoint (Queries actions of RuleDetail)

        Parameter set [ ById ] - The Get-DattoEDRRuleDetailsActions cmdlet invokes the GET method of the /api/RuleDetails/{id}/actions/{fk} endpoint (Find a related item by id for actions)

    .PARAMETER Id
        RuleDetail id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for actions

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRRuleDetailsActions -Id '1234567890'

        Returns the result of the /api/RuleDetails/{id}/actions endpoint

    .EXAMPLE
        Get-DattoEDRRuleDetailsActions -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/RuleDetails/{id}/actions endpoint

    .EXAMPLE
        Get-DattoEDRRuleDetailsActions -Id '1234567890' -AllResults

        Returns every item from the /api/RuleDetails/{id}/actions endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRRuleDetailsActions -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/RuleDetails/{id}/actions/{fk} endpoint

    .NOTES
        Endpoint : GET /api/RuleDetails/{id}/actions
        Endpoint : GET /api/RuleDetails/{id}/actions/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RuleDetail/Get-DattoEDRRuleDetailsActions.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRRuleDetailsActionsById')]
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
                $ResourceUri = "/api/RuleDetails/$([System.Uri]::EscapeDataString($Id))/actions/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/RuleDetails/$([System.Uri]::EscapeDataString($Id))/actions"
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
