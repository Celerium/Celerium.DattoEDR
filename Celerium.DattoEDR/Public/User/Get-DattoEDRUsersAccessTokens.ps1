function Get-DattoEDRUsersAccessTokens {
<#
    .SYNOPSIS
        Queries accessTokens of UserIdentity / Find a related item by id for accessTokens

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRUsersAccessTokens cmdlet invokes the GET method of the /api/users/{id}/accessTokens endpoint (Queries accessTokens of UserIdentity)

        Parameter set [ ById ] - The Get-DattoEDRUsersAccessTokens cmdlet invokes the GET method of the /api/users/{id}/accessTokens/{fk} endpoint (Find a related item by id for accessTokens)

    .PARAMETER Id
        UserIdentity id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for accessTokens

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRUsersAccessTokens -Id '1234567890'

        Returns the result of the /api/users/{id}/accessTokens endpoint

    .EXAMPLE
        Get-DattoEDRUsersAccessTokens -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/users/{id}/accessTokens endpoint

    .EXAMPLE
        Get-DattoEDRUsersAccessTokens -Id '1234567890' -AllResults

        Returns every item from the /api/users/{id}/accessTokens endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRUsersAccessTokens -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/users/{id}/accessTokens/{fk} endpoint

    .NOTES
        Endpoint : GET /api/users/{id}/accessTokens
        Endpoint : GET /api/users/{id}/accessTokens/{fk}

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Get-DattoEDRUsersAccessTokens.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRUsersAccessTokensById')]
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
                $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/accessTokens/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/accessTokens"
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
