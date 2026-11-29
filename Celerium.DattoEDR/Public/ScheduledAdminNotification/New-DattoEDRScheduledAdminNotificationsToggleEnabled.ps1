function New-DattoEDRScheduledAdminNotificationsToggleEnabled {
<#
    .SYNOPSIS
        Calls the POST method of the /api/ScheduledAdminNotifications/toggleEnabled endpoint

    .DESCRIPTION
        The New-DattoEDRScheduledAdminNotificationsToggleEnabled cmdlet invokes the POST method of the /api/ScheduledAdminNotifications/toggleEnabled endpoint (Calls the /api/ScheduledAdminNotifications/toggleEnabled endpoint)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - createdBy (string)
        - createdOn (string)
        - data (object)
        - enabled (boolean)
        - id (string)
        - locationId (string)
        - name (string)
        - notificationType (string)
        - organizationId (string)
        - recipients (string)
        - schedule (string)
        - subject (string)
        - timezone (string)
        - timezoneOffset (string)
        - updatedBy (string)
        - updatedOn (string)

    .EXAMPLE
        New-DattoEDRScheduledAdminNotificationsToggleEnabled -Data @{} -WhatIf

        Shows the POST request to the /api/ScheduledAdminNotifications/toggleEnabled endpoint without sending it

    .NOTES
        Endpoint : POST /api/ScheduledAdminNotifications/toggleEnabled

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ScheduledAdminNotification/New-DattoEDRScheduledAdminNotificationsToggleEnabled.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true)]
        [object]$Data
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/api/ScheduledAdminNotifications/toggleEnabled"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
