function New-DattoEDRAlertsUnarchive {
<#
    .SYNOPSIS
        Unarchives alerts

    .DESCRIPTION
        The New-DattoEDRAlertsUnarchive cmdlet invokes the POST method of the /api/Alerts/unarchive endpoint (Unarchives alerts)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Where
        Defines the where value

    .EXAMPLE
        New-DattoEDRAlertsUnarchive -WhatIf

        Shows the POST request to the /api/Alerts/unarchive endpoint without sending it

    .NOTES
        Endpoint : POST /api/Alerts/unarchive

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Alert/New-DattoEDRAlertsUnarchive.html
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

        $ResourceUri = "/api/Alerts/unarchive"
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
