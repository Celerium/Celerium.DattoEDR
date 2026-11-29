function Get-DattoEDRExtensionsVersions {
<#
    .SYNOPSIS
        Queries versions of Extension / Find a related item by id for versions

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRExtensionsVersions cmdlet invokes the GET method of the /api/Extensions/{id}/versions endpoint (Queries versions of Extension)

        Parameter set [ ById ] - The Get-DattoEDRExtensionsVersions cmdlet invokes the GET method of the /api/Extensions/{id}/versions/{fk} endpoint (Find a related item by id for versions)

    .PARAMETER Id
        Extension id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for versions

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRExtensionsVersions -Id '1234567890'

        Returns the result of the /api/Extensions/{id}/versions endpoint

    .EXAMPLE
        Get-DattoEDRExtensionsVersions -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/Extensions/{id}/versions endpoint

    .EXAMPLE
        Get-DattoEDRExtensionsVersions -Id '1234567890' -AllResults

        Returns every item from the /api/Extensions/{id}/versions endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRExtensionsVersions -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/Extensions/{id}/versions/{fk} endpoint

    .NOTES
        Endpoint : GET /api/Extensions/{id}/versions
        Endpoint : GET /api/Extensions/{id}/versions/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Extension/Get-DattoEDRExtensionsVersions.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRExtensionsVersionsById')]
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
                $ResourceUri = "/api/Extensions/$([System.Uri]::EscapeDataString($Id))/versions/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/Extensions/$([System.Uri]::EscapeDataString($Id))/versions"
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
