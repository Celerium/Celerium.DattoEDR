function New-DattoEDRBoxAutostartsCsv {
<#
    .SYNOPSIS
        Downloads CSV data for the specified filter

    .DESCRIPTION
        The New-DattoEDRBoxAutostartsCsv cmdlet invokes the POST method of the /api/BoxAutostarts/csv endpoint (Downloads CSV data for the specified filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - avPositives (number)
        - avTotal (number)
        - boxId (string)
        - commentCount (number)
        - compromised (boolean)
        - dynamicAnalysis (boolean)
        - failed (boolean)
        - fileRepId (string)
        - flagColor (string)
        - flagId (string)
        - flagName (string)
        - flagWeight (number)
        - hasAvScan (boolean)
        - hitCount (number)
        - id (string)
        - malicious (boolean)
        - managed (boolean)
        - md5 (string)
        - name (string)
        - notMalicious (boolean)
        - path (string)
        - sha1 (string)
        - sha256 (string)
        - signed (boolean)
        - size (number)
        - ssdeep (string)
        - staticAnalysis (boolean)
        - suspicious (boolean)
        - synapse (number)
        - threatName (string)

    .EXAMPLE
        New-DattoEDRBoxAutostartsCsv -Data @{} -WhatIf

        Shows the POST request to the /api/BoxAutostarts/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/BoxAutostarts/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxAutostart/New-DattoEDRBoxAutostartsCsv.html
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

        $ResourceUri = "/api/BoxAutostarts/csv"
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
