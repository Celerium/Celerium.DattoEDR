function New-DattoEDRSystemNotificationsUnarchive {
<#
    .SYNOPSIS
        Unarchives user notifications

    .DESCRIPTION
        The New-DattoEDRSystemNotificationsUnarchive cmdlet invokes the POST method of the /api/SystemNotifications/unarchive endpoint (Unarchives user notifications)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Where
        Defines the where value

    .EXAMPLE
        New-DattoEDRSystemNotificationsUnarchive -WhatIf

        Shows the POST request to the /api/SystemNotifications/unarchive endpoint without sending it

    .NOTES
        Endpoint : POST /api/SystemNotifications/unarchive

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SystemNotification/New-DattoEDRSystemNotificationsUnarchive.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/SystemNotifications/unarchive"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
