function Get-DattoEDRUsersUserActivity {
<#
    .SYNOPSIS
        Queries userActivity of UserIdentity / Find a related item by id for userActivity

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRUsersUserActivity cmdlet invokes the GET method of the /api/users/{id}/userActivity endpoint (Queries userActivity of UserIdentity)

        Parameter set [ ById ] - The Get-DattoEDRUsersUserActivity cmdlet invokes the GET method of the /api/users/{id}/userActivity/{fk} endpoint (Find a related item by id for userActivity)

    .PARAMETER Id
        UserIdentity id

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Fk
        Foreign key for userActivity

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRUsersUserActivity -Id '1234567890'

        Returns the result of the /api/users/{id}/userActivity endpoint

    .EXAMPLE
        Get-DattoEDRUsersUserActivity -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/users/{id}/userActivity endpoint

    .EXAMPLE
        Get-DattoEDRUsersUserActivity -Id '1234567890' -AllResults

        Returns every item from the /api/users/{id}/userActivity endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRUsersUserActivity -Id '1234567890' -Fk '1234567890'

        Returns the result of the /api/users/{id}/userActivity/{fk} endpoint

    .NOTES
        Endpoint : GET /api/users/{id}/userActivity
        Endpoint : GET /api/users/{id}/userActivity/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Get-DattoEDRUsersUserActivity.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRUsersUserActivityById')]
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
                $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/userActivity/$([System.Uri]::EscapeDataString($Fk))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'
            }
            default {
                $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/userActivity"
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
