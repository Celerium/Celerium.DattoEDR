function Set-DattoEDRScheduledAdminNotificationsPut {
<#
    .SYNOPSIS
        Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

    .DESCRIPTION
        Parameter set [ List ] - The Set-DattoEDRScheduledAdminNotificationsPut cmdlet invokes the PUT method of the /api/ScheduledAdminNotifications endpoint (Replace an existing model instance or insert a new one into the data source)

        Parameter set [ ById ] - The Set-DattoEDRScheduledAdminNotificationsPut cmdlet invokes the PUT method of the /api/ScheduledAdminNotifications/{id} endpoint (Replace attributes for a model instance and persist it into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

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

    .PARAMETER Id
        Model id

    .EXAMPLE
        Set-DattoEDRScheduledAdminNotificationsPut -Data @{} -WhatIf

        Shows the PUT request to the /api/ScheduledAdminNotifications endpoint without sending it

    .EXAMPLE
        Set-DattoEDRScheduledAdminNotificationsPut -Id '1234567890' -Data @{} -WhatIf

        Shows the PUT request to the /api/ScheduledAdminNotifications/{id} endpoint without sending it

    .NOTES
        Endpoint : PUT /api/ScheduledAdminNotifications
        Endpoint : PUT /api/ScheduledAdminNotifications/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ScheduledAdminNotification/Set-DattoEDRScheduledAdminNotificationsPut.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-DattoEDRScheduledAdminNotificationsByIdPut')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, ParameterSetName = 'List')]
        [Parameter(Mandatory = $true, ParameterSetName = 'ById')]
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

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/api/ScheduledAdminNotifications/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
            default {
                $ResourceUri = "/api/ScheduledAdminNotifications"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
        }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
