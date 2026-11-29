function Get-DattoEDRScheduledNotificationsFindOne {
<#
    .SYNOPSIS
        Find first instance of the model matched by filter from the data source

    .DESCRIPTION
        The Get-DattoEDRScheduledNotificationsFindOne cmdlet invokes the GET method of the /api/ScheduledNotifications/findOne endpoint (Find first instance of the model matched by filter from the data source)

    .PARAMETER Filter
        Filter defining fields, where, include, order, offset, and limit - must be a JSON-encoded string ('{"where":{"something":"value"}}'). See https://loopback.io/doc/en/lb3/Querying-data.html#using-stringified-json-in-rest-queries for more details.
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRScheduledNotificationsFindOne

        Returns the result of the /api/ScheduledNotifications/findOne endpoint

    .EXAMPLE
        Get-DattoEDRScheduledNotificationsFindOne -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/ScheduledNotifications/findOne endpoint

    .NOTES
        Endpoint : GET /api/ScheduledNotifications/findOne

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ScheduledNotification/Get-DattoEDRScheduledNotificationsFindOne.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Filter
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/ScheduledNotifications/findOne"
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
