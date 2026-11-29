function Get-DattoEDRSearchResultsResults {
<#
    .SYNOPSIS
        Returns search results

    .DESCRIPTION
        The Get-DattoEDRSearchResultsResults cmdlet invokes the GET method of the /api/SearchResults/results endpoint (Returns search results)

    .PARAMETER Page
        Defines the page value

    .PARAMETER PageSize
        Defines the pageSize value

    .PARAMETER SearchRequestId
        Defines the searchRequestId value

    .PARAMETER SortField
        Defines the sortField value

    .PARAMETER SortOrder
        Defines the sortOrder value

    .EXAMPLE
        Get-DattoEDRSearchResultsResults

        Returns the result of the /api/SearchResults/results endpoint

    .NOTES
        Endpoint : GET /api/SearchResults/results

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SearchResult/Get-DattoEDRSearchResultsResults.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [int64]$Page,

        [Parameter(Mandatory = $false)]
        [int64]$PageSize,

        [Parameter(Mandatory = $false)]
        [string]$SearchRequestId,

        [Parameter(Mandatory = $false)]
        [string]$SortField,

        [Parameter(Mandatory = $false)]
        [string]$SortOrder
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/SearchResults/results"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-DattoEDRRequest @InvokeParams

    }

    end {}

}
