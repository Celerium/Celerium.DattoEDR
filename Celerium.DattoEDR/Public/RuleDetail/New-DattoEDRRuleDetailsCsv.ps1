function New-DattoEDRRuleDetailsCsv {
<#
    .SYNOPSIS
        Downloads CSV data for the specified filter

    .DESCRIPTION
        The New-DattoEDRRuleDetailsCsv cmdlet invokes the POST method of the /api/RuleDetails/csv endpoint (Downloads CSV data for the specified filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - active (boolean)
        - createdBy (string)
        - createdOn (string)
        - deleted (boolean)
        - description (string)
        - id (string)
        - isolateHost (boolean)
        - killProcess (boolean)
        - mitreId (string)
        - mitreTactic (string)
        - name (string)
        - quarantineFile (boolean)
        - severity (string)
        - severitySort (number)
        - short (string)
        - sourceId (string)
        - sourceVersion (string)
        - type (string)
        - updatedBy (string)
        - updatedOn (string)
        - versionCount (number)

    .EXAMPLE
        New-DattoEDRRuleDetailsCsv -Data @{} -WhatIf

        Shows the POST request to the /api/RuleDetails/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/RuleDetails/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RuleDetail/New-DattoEDRRuleDetailsCsv.html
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

        $ResourceUri = "/api/RuleDetails/csv"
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
