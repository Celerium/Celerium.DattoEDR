function Get-DattoEDRAlertsResponse {
<#
    .SYNOPSIS
        Queries response of Alert / Find a related item by id for response

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRAlertsResponse cmdlet invokes the GET method of the /api/Alerts/{id}/response endpoint (Queries response of Alert)

        Parameter set [ ById ] - The Get-DattoEDRAlertsResponse cmdlet invokes the GET method of the /api/Alerts/{id}/response/{fk} endpoint (Find a related item by id for response)

    .PARAMETER Id
        Alert id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for response

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRAlertsResponse -Id '1234567890'

        Returns the result of the /api/Alerts/{id}/response endpoint

    .EXAMPLE
        Get-DattoEDRAlertsResponse -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/Alerts/{id}/response endpoint

    .EXAMPLE
        Get-DattoEDRAlertsResponse -Id '1234567890' -AllResults

        Returns every item from the /api/Alerts/{id}/response endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRAlertsResponse -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/Alerts/{id}/response/{fk} endpoint

    .NOTES
        Endpoint : GET /api/Alerts/{id}/response
        Endpoint : GET /api/Alerts/{id}/response/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Alert/Get-DattoEDRAlertsResponse.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRAlertsResponseById')]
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
                $ResourceUri = "/api/Alerts/$([System.Uri]::EscapeDataString($Id))/response/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/Alerts/$([System.Uri]::EscapeDataString($Id))/response"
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
