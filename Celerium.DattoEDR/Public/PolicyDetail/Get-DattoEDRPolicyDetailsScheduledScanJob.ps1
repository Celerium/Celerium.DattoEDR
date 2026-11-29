function Get-DattoEDRPolicyDetailsScheduledScanJob {
<#
    .SYNOPSIS
        Queries scheduledScanJob of PolicyDetail / Find a related item by id for scheduledScanJob

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRPolicyDetailsScheduledScanJob cmdlet invokes the GET method of the /api/PolicyDetails/{id}/scheduledScanJob endpoint (Queries scheduledScanJob of PolicyDetail)

        Parameter set [ ById ] - The Get-DattoEDRPolicyDetailsScheduledScanJob cmdlet invokes the GET method of the /api/PolicyDetails/{id}/scheduledScanJob/{fk} endpoint (Find a related item by id for scheduledScanJob)

    .PARAMETER Id
        PolicyDetail id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for scheduledScanJob

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRPolicyDetailsScheduledScanJob -Id '1234567890'

        Returns the result of the /api/PolicyDetails/{id}/scheduledScanJob endpoint

    .EXAMPLE
        Get-DattoEDRPolicyDetailsScheduledScanJob -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/PolicyDetails/{id}/scheduledScanJob endpoint

    .EXAMPLE
        Get-DattoEDRPolicyDetailsScheduledScanJob -Id '1234567890' -AllResults

        Returns every item from the /api/PolicyDetails/{id}/scheduledScanJob endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRPolicyDetailsScheduledScanJob -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/PolicyDetails/{id}/scheduledScanJob/{fk} endpoint

    .NOTES
        Endpoint : GET /api/PolicyDetails/{id}/scheduledScanJob
        Endpoint : GET /api/PolicyDetails/{id}/scheduledScanJob/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PolicyDetail/Get-DattoEDRPolicyDetailsScheduledScanJob.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRPolicyDetailsScheduledScanJobById')]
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
                $ResourceUri = "/api/PolicyDetails/$([System.Uri]::EscapeDataString($Id))/scheduledScanJob/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/PolicyDetails/$([System.Uri]::EscapeDataString($Id))/scheduledScanJob"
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
