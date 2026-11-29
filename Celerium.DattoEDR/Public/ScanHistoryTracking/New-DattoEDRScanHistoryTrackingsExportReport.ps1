function New-DattoEDRScanHistoryTrackingsExportReport {
<#
    .SYNOPSIS
        Export Datto AV Scan History to report

    .DESCRIPTION
        The New-DattoEDRScanHistoryTrackingsExportReport cmdlet invokes the POST method of the /api/ScanHistoryTrackings/exportReport endpoint (Export Datto AV Scan History to report)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - agentId (string)
        - createdOn (string)
        - id (string)
        - scanTime (string)
        - scanType (string)
        - status (string)

    .EXAMPLE
        New-DattoEDRScanHistoryTrackingsExportReport -Data @{} -WhatIf

        Shows the POST request to the /api/ScanHistoryTrackings/exportReport endpoint without sending it

    .NOTES
        Endpoint : POST /api/ScanHistoryTrackings/exportReport

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ScanHistoryTracking/New-DattoEDRScanHistoryTrackingsExportReport.html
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

        $ResourceUri = "/api/ScanHistoryTrackings/exportReport"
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
