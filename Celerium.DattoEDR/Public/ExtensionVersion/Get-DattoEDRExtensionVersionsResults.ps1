function Get-DattoEDRExtensionVersionsResults {
<#
    .SYNOPSIS
        Queries results of ExtensionVersion / Find a related item by id for results

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRExtensionVersionsResults cmdlet invokes the GET method of the /api/ExtensionVersions/{id}/results endpoint (Queries results of ExtensionVersion)

        Parameter set [ ById ] - The Get-DattoEDRExtensionVersionsResults cmdlet invokes the GET method of the /api/ExtensionVersions/{id}/results/{fk} endpoint (Find a related item by id for results)

    .PARAMETER Id
        ExtensionVersion id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for results

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRExtensionVersionsResults -Id '1234567890'

        Returns the result of the /api/ExtensionVersions/{id}/results endpoint

    .EXAMPLE
        Get-DattoEDRExtensionVersionsResults -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/ExtensionVersions/{id}/results endpoint

    .EXAMPLE
        Get-DattoEDRExtensionVersionsResults -Id '1234567890' -AllResults

        Returns every item from the /api/ExtensionVersions/{id}/results endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRExtensionVersionsResults -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/ExtensionVersions/{id}/results/{fk} endpoint

    .NOTES
        Endpoint : GET /api/ExtensionVersions/{id}/results
        Endpoint : GET /api/ExtensionVersions/{id}/results/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionVersion/Get-DattoEDRExtensionVersionsResults.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRExtensionVersionsResultsById')]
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
                $ResourceUri = "/api/ExtensionVersions/$([System.Uri]::EscapeDataString($Id))/results/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/ExtensionVersions/$([System.Uri]::EscapeDataString($Id))/results"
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
