function Get-DattoEDRScheduledAdminNotifications {
<#
    .SYNOPSIS
        Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRScheduledAdminNotifications cmdlet invokes the GET method of the /api/ScheduledAdminNotifications endpoint (Find all instances of the model matched by filter from the data source)

        Parameter set [ ById ] - The Get-DattoEDRScheduledAdminNotifications cmdlet invokes the GET method of the /api/ScheduledAdminNotifications/{id} endpoint (Find a model instance by {{id}} from the data source)

    .PARAMETER Filter
        Filter defining fields, where, include, order, offset, and limit - must be a JSON-encoded string ('{"where":{"something":"value"}}'). See https://loopback.io/doc/en/lb3/Querying-data.html#using-stringified-json-in-rest-queries for more details.
        Accepts a hashtable, an object, or a JSON string

    .PARAMETER Id
        Model id

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRScheduledAdminNotifications

        Returns the result of the /api/ScheduledAdminNotifications endpoint

    .EXAMPLE
        Get-DattoEDRScheduledAdminNotifications -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/ScheduledAdminNotifications endpoint

    .EXAMPLE
        Get-DattoEDRScheduledAdminNotifications -AllResults

        Returns every item from the /api/ScheduledAdminNotifications endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRScheduledAdminNotifications -Id '1234567890'

        Returns the result of the /api/ScheduledAdminNotifications/{id} endpoint

    .EXAMPLE
        Get-DattoEDRScheduledAdminNotifications -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/ScheduledAdminNotifications/{id} endpoint

    .NOTES
        Endpoint : GET /api/ScheduledAdminNotifications
        Endpoint : GET /api/ScheduledAdminNotifications/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ScheduledAdminNotification/Get-DattoEDRScheduledAdminNotifications.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRScheduledAdminNotificationsById')]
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
                $ResourceUri = "/api/ScheduledAdminNotifications/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'
            }
            default {
                $ResourceUri = "/api/ScheduledAdminNotifications"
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
