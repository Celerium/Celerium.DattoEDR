function Get-DattoEDROrganizationsLocations {
<#
    .SYNOPSIS
        Queries locations of Organization / Find a related item by id for locations

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDROrganizationsLocations cmdlet invokes the GET method of the /api/Organizations/{id}/locations endpoint (Queries locations of Organization)

        Parameter set [ ById ] - The Get-DattoEDROrganizationsLocations cmdlet invokes the GET method of the /api/Organizations/{id}/locations/{fk} endpoint (Find a related item by id for locations)

    .PARAMETER Id
        Organization id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for locations

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDROrganizationsLocations -Id '1234567890'

        Returns the result of the /api/Organizations/{id}/locations endpoint

    .EXAMPLE
        Get-DattoEDROrganizationsLocations -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/Organizations/{id}/locations endpoint

    .EXAMPLE
        Get-DattoEDROrganizationsLocations -Id '1234567890' -AllResults

        Returns every item from the /api/Organizations/{id}/locations endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDROrganizationsLocations -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/Organizations/{id}/locations/{fk} endpoint

    .NOTES
        Endpoint : GET /api/Organizations/{id}/locations
        Endpoint : GET /api/Organizations/{id}/locations/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Organization/Get-DattoEDROrganizationsLocations.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDROrganizationsLocationsById')]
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
                $ResourceUri = "/api/Organizations/$([System.Uri]::EscapeDataString($Id))/locations/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/Organizations/$([System.Uri]::EscapeDataString($Id))/locations"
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
