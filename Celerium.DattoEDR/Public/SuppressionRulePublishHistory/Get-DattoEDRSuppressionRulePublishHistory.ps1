function Get-DattoEDRSuppressionRulePublishHistory {
<#
    .SYNOPSIS
        Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRSuppressionRulePublishHistory cmdlet invokes the GET method of the /api/SuppressionRulePublishHistory endpoint (Find all instances of the model matched by filter from the data source)

        Parameter set [ ById ] - The Get-DattoEDRSuppressionRulePublishHistory cmdlet invokes the GET method of the /api/SuppressionRulePublishHistory/{id} endpoint (Find a model instance by {{id}} from the data source)

    .PARAMETER Filter
        Filter defining fields, where, include, order, offset, and limit - must be a JSON-encoded string ('{"where":{"something":"value"}}'). See https://loopback.io/doc/en/lb3/Querying-data.html#using-stringified-json-in-rest-queries for more details.
        Accepts a hashtable, an object, or a JSON string

    .PARAMETER Id
        Model id

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRSuppressionRulePublishHistory

        Returns the result of the /api/SuppressionRulePublishHistory endpoint

    .EXAMPLE
        Get-DattoEDRSuppressionRulePublishHistory -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/SuppressionRulePublishHistory endpoint

    .EXAMPLE
        Get-DattoEDRSuppressionRulePublishHistory -AllResults

        Returns every item from the /api/SuppressionRulePublishHistory endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRSuppressionRulePublishHistory -Id '1234567890'

        Returns the result of the /api/SuppressionRulePublishHistory/{id} endpoint

    .EXAMPLE
        Get-DattoEDRSuppressionRulePublishHistory -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/SuppressionRulePublishHistory/{id} endpoint

    .NOTES
        Endpoint : GET /api/SuppressionRulePublishHistory
        Endpoint : GET /api/SuppressionRulePublishHistory/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRulePublishHistory/Get-DattoEDRSuppressionRulePublishHistory.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRSuppressionRulePublishHistoryById')]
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
                $ResourceUri = "/api/SuppressionRulePublishHistory/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'
            }
            default {
                $ResourceUri = "/api/SuppressionRulePublishHistory"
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
