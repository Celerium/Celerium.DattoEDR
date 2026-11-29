function Get-DattoEDRBoxMemscansComments {
<#
    .SYNOPSIS
        Queries comments of BoxMemscan / Find a related item by id for comments

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRBoxMemscansComments cmdlet invokes the GET method of the /api/BoxMemscans/{id}/comments endpoint (Queries comments of BoxMemscan)

        Parameter set [ ById ] - The Get-DattoEDRBoxMemscansComments cmdlet invokes the GET method of the /api/BoxMemscans/{id}/comments/{fk} endpoint (Find a related item by id for comments)

    .PARAMETER Id
        BoxMemscan id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for comments

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRBoxMemscansComments -Id '1234567890'

        Returns the result of the /api/BoxMemscans/{id}/comments endpoint

    .EXAMPLE
        Get-DattoEDRBoxMemscansComments -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/BoxMemscans/{id}/comments endpoint

    .EXAMPLE
        Get-DattoEDRBoxMemscansComments -Id '1234567890' -AllResults

        Returns every item from the /api/BoxMemscans/{id}/comments endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRBoxMemscansComments -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/BoxMemscans/{id}/comments/{fk} endpoint

    .NOTES
        Endpoint : GET /api/BoxMemscans/{id}/comments
        Endpoint : GET /api/BoxMemscans/{id}/comments/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxMemscan/Get-DattoEDRBoxMemscansComments.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRBoxMemscansCommentsById')]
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
                $ResourceUri = "/api/BoxMemscans/$([System.Uri]::EscapeDataString($Id))/comments/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/BoxMemscans/$([System.Uri]::EscapeDataString($Id))/comments"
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
