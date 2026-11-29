function New-DattoEDRFileDwellTimesCsv {
<#
    .SYNOPSIS
        Downloads CSV data for the specified filter

    .DESCRIPTION
        The New-DattoEDRFileDwellTimesCsv cmdlet invokes the POST method of the /api/FileDwellTimes/csv endpoint (Downloads CSV data for the specified filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - attackOn (string)
        - createdOn (string)
        - detectionDays (number)
        - dwellDays (number)
        - fileRepId (string)
        - firstSeenOn (string)
        - flagColor (string)
        - flagId (string)
        - flagName (string)
        - flagWeight (number)
        - id (number)
        - lastSeenOn (string)
        - malicious (boolean)
        - name (string)
        - notMalicious (boolean)
        - responseDays (number)
        - suspicious (boolean)
        - threatName (string)
        - threatWeight (number)
        - unknown (boolean)
        - updatedOn (string)
        - variantId (string)
        - variantType (string)
        - whitelist (boolean)

    .EXAMPLE
        New-DattoEDRFileDwellTimesCsv -Data @{} -WhatIf

        Shows the POST request to the /api/FileDwellTimes/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/FileDwellTimes/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/FileDwellTime/New-DattoEDRFileDwellTimesCsv.html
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

        $ResourceUri = "/api/FileDwellTimes/csv"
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
