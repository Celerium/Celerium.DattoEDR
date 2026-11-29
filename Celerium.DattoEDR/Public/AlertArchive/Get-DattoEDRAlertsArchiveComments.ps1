function Get-DattoEDRAlertsArchiveComments {
<#
    .SYNOPSIS
        Queries comments of AlertArchive / Find a related item by id for comments

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRAlertsArchiveComments cmdlet invokes the GET method of the /api/AlertsArchive/{id}/comments endpoint (Queries comments of AlertArchive)

        Parameter set [ ById ] - The Get-DattoEDRAlertsArchiveComments cmdlet invokes the GET method of the /api/AlertsArchive/{id}/comments/{fk} endpoint (Find a related item by id for comments)

    .PARAMETER Id
        AlertArchive id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for comments

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRAlertsArchiveComments -Id '1234567890'

        Returns the result of the /api/AlertsArchive/{id}/comments endpoint

    .EXAMPLE
        Get-DattoEDRAlertsArchiveComments -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/AlertsArchive/{id}/comments endpoint

    .EXAMPLE
        Get-DattoEDRAlertsArchiveComments -Id '1234567890' -AllResults

        Returns every item from the /api/AlertsArchive/{id}/comments endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRAlertsArchiveComments -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/AlertsArchive/{id}/comments/{fk} endpoint

    .NOTES
        Endpoint : GET /api/AlertsArchive/{id}/comments
        Endpoint : GET /api/AlertsArchive/{id}/comments/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertArchive/Get-DattoEDRAlertsArchiveComments.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRAlertsArchiveCommentsById')]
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
                $ResourceUri = "/api/AlertsArchive/$([System.Uri]::EscapeDataString($Id))/comments/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/AlertsArchive/$([System.Uri]::EscapeDataString($Id))/comments"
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
