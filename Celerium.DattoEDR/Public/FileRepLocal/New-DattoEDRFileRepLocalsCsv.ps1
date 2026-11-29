function New-DattoEDRFileRepLocalsCsv {
<#
    .SYNOPSIS
        Downloads CSV data for the specified filter

    .DESCRIPTION
        The New-DattoEDRFileRepLocalsCsv cmdlet invokes the POST method of the /api/FileRepLocals/csv endpoint (Downloads CSV data for the specified filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - avPositives (number)
        - avResults (object)
        - avThreatName (string)
        - avTotal (number)
        - created (string)
        - dynamicAnalysis (boolean)
        - entropy (number)
        - failed (boolean)
        - flagColor (string)
        - flagId (string)
        - flagName (string)
        - hasAvScan (boolean)
        - id (string)
        - lastProcessed (string)
        - lastSeen (string)
        - lastSubmitted (string)
        - malicious (boolean)
        - managed (boolean)
        - md5 (string)
        - name (string)
        - notAnalyzed (boolean)
        - notMalicious (boolean)
        - path (string)
        - sha1 (string)
        - sha256 (string)
        - signature (object)
        - signed (boolean)
        - size (number)
        - ssdeep (string)
        - static (object)

    .EXAMPLE
        New-DattoEDRFileRepLocalsCsv -Data @{} -WhatIf

        Shows the POST request to the /api/FileRepLocals/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/FileRepLocals/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/FileRepLocal/New-DattoEDRFileRepLocalsCsv.html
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

        $ResourceUri = "/api/FileRepLocals/csv"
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
