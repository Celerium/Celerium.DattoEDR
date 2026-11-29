function New-DattoEDRRuleVersionsCsv {
<#
    .SYNOPSIS
        Downloads CSV data for the specified filter

    .DESCRIPTION
        The New-DattoEDRRuleVersionsCsv cmdlet invokes the POST method of the /api/RuleVersions/csv endpoint (Downloads CSV data for the specified filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - body (string)
        - createdBy (string)
        - createdOn (string)
        - data (object)
        - description (string)
        - detectionEngine (string)
        - id (string)
        - mitreId (string)
        - mitreTactic (string)
        - name (string)
        - recommendation (object)
        - ruleId (string)
        - severity (string)
        - sha256 (string)
        - short (string)

    .EXAMPLE
        New-DattoEDRRuleVersionsCsv -Data @{} -WhatIf

        Shows the POST request to the /api/RuleVersions/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/RuleVersions/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RuleVersion/New-DattoEDRRuleVersionsCsv.html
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

        $ResourceUri = "/api/RuleVersions/csv"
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
