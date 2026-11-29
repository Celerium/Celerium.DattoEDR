function New-DattoEDRSuppressionRuleVersionsCsv {
<#
    .SYNOPSIS
        Downloads CSV data for the specified filter

    .DESCRIPTION
        The New-DattoEDRSuppressionRuleVersionsCsv cmdlet invokes the POST method of the /api/SuppressionRuleVersions/csv endpoint (Downloads CSV data for the specified filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - createdBy (string)
        - createdOn (string)
        - description (string)
        - id (string)
        - metadata (string)
        - name (string)
        - sha256 (string)
        - suppressionRuleId (string)

    .EXAMPLE
        New-DattoEDRSuppressionRuleVersionsCsv -Data @{} -WhatIf

        Shows the POST request to the /api/SuppressionRuleVersions/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/SuppressionRuleVersions/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRuleVersion/New-DattoEDRSuppressionRuleVersionsCsv.html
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

        $ResourceUri = "/api/SuppressionRuleVersions/csv"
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
