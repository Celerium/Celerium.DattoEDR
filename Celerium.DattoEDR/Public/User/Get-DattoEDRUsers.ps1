function Get-DattoEDRUsers {
<#
    .SYNOPSIS
        Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRUsers cmdlet invokes the GET method of the /api/users endpoint (Find all instances of the model matched by filter from the data source)

        Parameter set [ ById ] - The Get-DattoEDRUsers cmdlet invokes the GET method of the /api/users/{id} endpoint (Find a model instance by {{id}} from the data source)

    .PARAMETER Filter
        Filter defining fields, where, include, order, offset, and limit - must be a JSON-encoded string ('{"where":{"something":"value"}}'). See https://loopback.io/doc/en/lb3/Querying-data.html#using-stringified-json-in-rest-queries for more details.
        Accepts a hashtable, an object, or a JSON string

    .PARAMETER Id
        Model id

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRUsers

        Returns the result of the /api/users endpoint

    .EXAMPLE
        Get-DattoEDRUsers -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/users endpoint

    .EXAMPLE
        Get-DattoEDRUsers -AllResults

        Returns every item from the /api/users endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRUsers -Id '1234567890'

        Returns the result of the /api/users/{id} endpoint

    .EXAMPLE
        Get-DattoEDRUsers -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/users/{id} endpoint

    .NOTES
        Endpoint : GET /api/users
        Endpoint : GET /api/users/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Get-DattoEDRUsers.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRUsersById')]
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
                $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'
            }
            default {
                $ResourceUri = "/api/users"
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
