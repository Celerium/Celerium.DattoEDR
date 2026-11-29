function New-DattoEDRScanHistoryTrackings {
<#
    .SYNOPSIS
        Create a new instance of the model and persist it into the data source

    .DESCRIPTION
        The New-DattoEDRScanHistoryTrackings cmdlet invokes the POST method of the /api/ScanHistoryTrackings endpoint (Create a new instance of the model and persist it into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

        Body properties:
        - agentId (string)
        - createdOn (string)
        - id (string)
        - scanTime (string)
        - scanType (string)
        - status (string)

    .EXAMPLE
        New-DattoEDRScanHistoryTrackings -Data @{} -WhatIf

        Shows the POST request to the /api/ScanHistoryTrackings endpoint without sending it

    .NOTES
        Endpoint : POST /api/ScanHistoryTrackings

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ScanHistoryTracking/New-DattoEDRScanHistoryTrackings.html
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

        $ResourceUri = "/api/ScanHistoryTrackings"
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
