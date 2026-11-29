function New-DattoEDRSystemNotificationsArchive {
<#
    .SYNOPSIS
        Archives user notifications

    .DESCRIPTION
        The New-DattoEDRSystemNotificationsArchive cmdlet invokes the POST method of the /api/SystemNotifications/archive endpoint (Archives user notifications)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Where
        Defines the where value

    .EXAMPLE
        New-DattoEDRSystemNotificationsArchive -WhatIf

        Shows the POST request to the /api/SystemNotifications/archive endpoint without sending it

    .NOTES
        Endpoint : POST /api/SystemNotifications/archive

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SystemNotification/New-DattoEDRSystemNotificationsArchive.html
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

        $ResourceUri = "/api/SystemNotifications/archive"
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
