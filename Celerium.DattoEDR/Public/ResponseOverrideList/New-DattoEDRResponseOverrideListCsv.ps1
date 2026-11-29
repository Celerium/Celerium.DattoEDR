function New-DattoEDRResponseOverrideListCsv {
<#
    .SYNOPSIS
        Downloads CSV data for the specified filter

    .DESCRIPTION
        The New-DattoEDRResponseOverrideListCsv cmdlet invokes the POST method of the /api/ResponseOverrideList/csv endpoint (Downloads CSV data for the specified filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - id (string)
        - isolateHost (boolean)
        - killProcess (boolean)
        - name (string)
        - policyId (string)
        - quarantineFile (boolean)
        - ruleId (string)
        - severity (number)
        - severitySort (number)

    .EXAMPLE
        New-DattoEDRResponseOverrideListCsv -Data @{} -WhatIf

        Shows the POST request to the /api/ResponseOverrideList/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/ResponseOverrideList/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ResponseOverrideList/New-DattoEDRResponseOverrideListCsv.html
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

        $ResourceUri = "/api/ResponseOverrideList/csv"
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
