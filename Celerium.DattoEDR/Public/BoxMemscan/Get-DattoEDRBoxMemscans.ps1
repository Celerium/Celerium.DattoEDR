function Get-DattoEDRBoxMemscans {
<#
    .SYNOPSIS
        Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRBoxMemscans cmdlet invokes the GET method of the /api/BoxMemscans endpoint (Find all instances of the model matched by filter from the data source)

        Parameter set [ ById ] - The Get-DattoEDRBoxMemscans cmdlet invokes the GET method of the /api/BoxMemscans/{id} endpoint (Find a model instance by {{id}} from the data source)

    .PARAMETER Filter
        Filter defining fields, where, include, order, offset, and limit - must be a JSON-encoded string ('{"where":{"something":"value"}}'). See https://loopback.io/doc/en/lb3/Querying-data.html#using-stringified-json-in-rest-queries for more details.
        Accepts a hashtable, an object, or a JSON string

    .PARAMETER Id
        Model id

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRBoxMemscans

        Returns the result of the /api/BoxMemscans endpoint

    .EXAMPLE
        Get-DattoEDRBoxMemscans -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/BoxMemscans endpoint

    .EXAMPLE
        Get-DattoEDRBoxMemscans -AllResults

        Returns every item from the /api/BoxMemscans endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRBoxMemscans -Id '1234567890'

        Returns the result of the /api/BoxMemscans/{id} endpoint

    .EXAMPLE
        Get-DattoEDRBoxMemscans -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/BoxMemscans/{id} endpoint

    .NOTES
        Endpoint : GET /api/BoxMemscans
        Endpoint : GET /api/BoxMemscans/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxMemscan/Get-DattoEDRBoxMemscans.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRBoxMemscansById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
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
                $ResourceUri = "/api/BoxMemscans/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'
            }
            default {
                $ResourceUri = "/api/BoxMemscans"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters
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
