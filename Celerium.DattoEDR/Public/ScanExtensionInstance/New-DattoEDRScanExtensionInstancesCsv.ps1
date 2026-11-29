function New-DattoEDRScanExtensionInstancesCsv {
<#
    .SYNOPSIS
        Downloads CSV data for the specified filter

    .DESCRIPTION
        The New-DattoEDRScanExtensionInstancesCsv cmdlet invokes the POST method of the /api/ScanExtensionInstances/csv endpoint (Downloads CSV data for the specified filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - endedOn (string)
        - extensionId (string)
        - extensionVersionId (string)
        - hostId (string)
        - hostScanId (string)
        - hostname (string)
        - id (number)
        - name (string)
        - scanId (string)
        - scannedOn (string)
        - startedOn (string)
        - success (boolean)
        - threatStatus (string)

    .EXAMPLE
        New-DattoEDRScanExtensionInstancesCsv -Data @{} -WhatIf

        Shows the POST request to the /api/ScanExtensionInstances/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/ScanExtensionInstances/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ScanExtensionInstance/New-DattoEDRScanExtensionInstancesCsv.html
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

        $ResourceUri = "/api/ScanExtensionInstances/csv"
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
