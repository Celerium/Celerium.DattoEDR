function Get-DattoEDROrganizationDetailsLocations {
<#
    .SYNOPSIS
        Queries locations of OrganizationDetail / Find a related item by id for locations

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDROrganizationDetailsLocations cmdlet invokes the GET method of the /api/OrganizationDetails/{id}/locations endpoint (Queries locations of OrganizationDetail)

        Parameter set [ ById ] - The Get-DattoEDROrganizationDetailsLocations cmdlet invokes the GET method of the /api/OrganizationDetails/{id}/locations/{fk} endpoint (Find a related item by id for locations)

    .PARAMETER Id
        OrganizationDetail id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for locations

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDROrganizationDetailsLocations -Id '1234567890'

        Returns the result of the /api/OrganizationDetails/{id}/locations endpoint

    .EXAMPLE
        Get-DattoEDROrganizationDetailsLocations -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/OrganizationDetails/{id}/locations endpoint

    .EXAMPLE
        Get-DattoEDROrganizationDetailsLocations -Id '1234567890' -AllResults

        Returns every item from the /api/OrganizationDetails/{id}/locations endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDROrganizationDetailsLocations -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/OrganizationDetails/{id}/locations/{fk} endpoint

    .NOTES
        Endpoint : GET /api/OrganizationDetails/{id}/locations
        Endpoint : GET /api/OrganizationDetails/{id}/locations/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/OrganizationDetail/Get-DattoEDROrganizationDetailsLocations.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDROrganizationDetailsLocationsById')]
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
                $ResourceUri = "/api/OrganizationDetails/$([System.Uri]::EscapeDataString($Id))/locations/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/OrganizationDetails/$([System.Uri]::EscapeDataString($Id))/locations"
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
