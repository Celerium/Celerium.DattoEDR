function New-DattoEDRAlertDetailsCsv {
<#
    .SYNOPSIS
        Downloads CSV data for the specified filter

    .DESCRIPTION
        The New-DattoEDRAlertDetailsCsv cmdlet invokes the POST method of the /api/AlertDetails/csv endpoint (Downloads CSV data for the specified filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - agentId (string)
        - archived (boolean)
        - avPositives (number)
        - avRatio (number)
        - avThreatName (string)
        - avTotal (number)
        - batchId (string)
        - createdOn (string)
        - data (object)
        - description (string)
        - deviceId (string)
        - dynamicAnalysis (boolean)
        - eventTime (string)
        - extensionSuccess (boolean)
        - fileRepId (string)
        - flagColor (string)
        - flagId (string)
        - flagName (string)
        - flagWeight (string)
        - hasAvScan (boolean)
        - hostId (string)
        - hostScanId (string)
        - hostname (string)
        - id (string)
        - ip (string)
        - itemId (string)
        - lastSeenOn (string)
        - locationId (string)
        - locationName (string)
        - malicious (boolean)

    .EXAMPLE
        New-DattoEDRAlertDetailsCsv -Data @{} -WhatIf

        Shows the POST request to the /api/AlertDetails/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/AlertDetails/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertDetail/New-DattoEDRAlertDetailsCsv.html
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

        $ResourceUri = "/api/AlertDetails/csv"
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
