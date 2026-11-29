function Get-DattoEDRUsersPersonalAccessTokens {
<#
    .SYNOPSIS
        Queries personalAccessTokens of UserIdentity / Find a related item by id for personalAccessTokens

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRUsersPersonalAccessTokens cmdlet invokes the GET method of the /api/users/{id}/personalAccessTokens endpoint (Queries personalAccessTokens of UserIdentity)

        Parameter set [ ById ] - The Get-DattoEDRUsersPersonalAccessTokens cmdlet invokes the GET method of the /api/users/{id}/personalAccessTokens/{fk} endpoint (Find a related item by id for personalAccessTokens)

    .PARAMETER Id
        UserIdentity id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for personalAccessTokens

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRUsersPersonalAccessTokens -Id '1234567890'

        Returns the result of the /api/users/{id}/personalAccessTokens endpoint

    .EXAMPLE
        Get-DattoEDRUsersPersonalAccessTokens -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/users/{id}/personalAccessTokens endpoint

    .EXAMPLE
        Get-DattoEDRUsersPersonalAccessTokens -Id '1234567890' -AllResults

        Returns every item from the /api/users/{id}/personalAccessTokens endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRUsersPersonalAccessTokens -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/users/{id}/personalAccessTokens/{fk} endpoint

    .NOTES
        Endpoint : GET /api/users/{id}/personalAccessTokens
        Endpoint : GET /api/users/{id}/personalAccessTokens/{fk}

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Get-DattoEDRUsersPersonalAccessTokens.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRUsersPersonalAccessTokensById')]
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
                $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/personalAccessTokens/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/personalAccessTokens"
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
