function Get-DattoEDRRolesPrincipals {
<#
    .SYNOPSIS
        Queries principals of role / Find a related item by id for principals

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRRolesPrincipals cmdlet invokes the GET method of the /api/roles/{id}/principals endpoint (Queries principals of role)

        Parameter set [ ById ] - The Get-DattoEDRRolesPrincipals cmdlet invokes the GET method of the /api/roles/{id}/principals/{fk} endpoint (Find a related item by id for principals)

    .PARAMETER Id
        role id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for principals

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRRolesPrincipals -Id '1234567890'

        Returns the result of the /api/roles/{id}/principals endpoint

    .EXAMPLE
        Get-DattoEDRRolesPrincipals -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/roles/{id}/principals endpoint

    .EXAMPLE
        Get-DattoEDRRolesPrincipals -Id '1234567890' -AllResults

        Returns every item from the /api/roles/{id}/principals endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRRolesPrincipals -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/roles/{id}/principals/{fk} endpoint

    .NOTES
        Endpoint : GET /api/roles/{id}/principals
        Endpoint : GET /api/roles/{id}/principals/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Role/Get-DattoEDRRolesPrincipals.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRRolesPrincipalsById')]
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
                $ResourceUri = "/api/roles/$([System.Uri]::EscapeDataString($Id))/principals/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/roles/$([System.Uri]::EscapeDataString($Id))/principals"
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
