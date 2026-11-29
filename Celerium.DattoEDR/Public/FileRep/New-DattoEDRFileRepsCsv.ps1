function New-DattoEDRFileRepsCsv {
<#
    .SYNOPSIS
        Downloads CSV data for the specified filter

    .DESCRIPTION
        The New-DattoEDRFileRepsCsv cmdlet invokes the POST method of the /api/FileReps/csv endpoint (Downloads CSV data for the specified filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - avPositives (number)
        - avResults (object)
        - avThreatName (string)
        - avTotal (number)
        - created (string)
        - dynamic (object)
        - dynamicAnalysis (boolean)
        - entropy (string)
        - fileInfo (object)
        - id (string)
        - knownAs (string)
        - lastProcessed (string)
        - malicious (boolean)
        - md5 (string)
        - name (string)
        - notAnalyzed (boolean)
        - notMalicious (boolean)
        - package (object)
        - path (string)
        - sha1 (string)
        - sha256 (string)
        - signature (object)
        - size (number)
        - source (string)
        - ssdeep (string)
        - static (object)
        - staticAnalysis (boolean)
        - suspicious (boolean)
        - synapse (number)
        - threatScore (number)

    .EXAMPLE
        New-DattoEDRFileRepsCsv -Data @{} -WhatIf

        Shows the POST request to the /api/FileReps/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/FileReps/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/FileRep/New-DattoEDRFileRepsCsv.html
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

        $ResourceUri = "/api/FileReps/csv"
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
