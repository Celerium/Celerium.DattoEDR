function Get-DattoEDRScheduledAdminNotificationsEditor {
<#
    .SYNOPSIS
        Fetches belongsTo relation editor

    .DESCRIPTION
        The Get-DattoEDRScheduledAdminNotificationsEditor cmdlet invokes the GET method of the /api/ScheduledAdminNotifications/{id}/editor endpoint (Fetches belongsTo relation editor)

    .PARAMETER Id
        ScheduledAdminNotification id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRScheduledAdminNotificationsEditor -Id '1234567890'

        Returns the result of the /api/ScheduledAdminNotifications/{id}/editor endpoint

    .NOTES
        Endpoint : GET /api/ScheduledAdminNotifications/{id}/editor

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ScheduledAdminNotification/Get-DattoEDRScheduledAdminNotificationsEditor.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [bool]$Refresh
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/ScheduledAdminNotifications/$([System.Uri]::EscapeDataString($Id))/editor"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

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
