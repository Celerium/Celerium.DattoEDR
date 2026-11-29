function New-DattoEDRAlertsArchive {
<#
    .SYNOPSIS
        Archives alerts

    .DESCRIPTION
        The New-DattoEDRAlertsArchive cmdlet invokes the POST method of the /api/Alerts/archive endpoint (Archives alerts)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Where
        Defines the where value

    .EXAMPLE
        New-DattoEDRAlertsArchive -WhatIf

        Shows the POST request to the /api/Alerts/archive endpoint without sending it

    .NOTES
        Endpoint : POST /api/Alerts/archive

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Alert/New-DattoEDRAlertsArchive.html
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

        $ResourceUri = "/api/Alerts/archive"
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
