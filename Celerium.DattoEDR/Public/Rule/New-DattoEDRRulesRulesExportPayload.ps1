function New-DattoEDRRulesRulesExportPayload {
<#
    .SYNOPSIS
        Calls the POST method of the /api/Rules/getRulesExportPayload endpoint

    .DESCRIPTION
        The New-DattoEDRRulesRulesExportPayload cmdlet invokes the POST method of the /api/Rules/getRulesExportPayload endpoint (Calls the /api/Rules/getRulesExportPayload endpoint)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - active (boolean)
        - createdBy (string)
        - createdOn (string)
        - deleted (boolean)
        - description (string)
        - detectionEngine (string)
        - id (string)
        - local (boolean)
        - mitreId (string)
        - mitreTactic (string)
        - name (string)
        - severity (string)
        - short (string)
        - sourceId (string)
        - sourceVersion (string)
        - type (string)
        - updatedBy (string)
        - updatedOn (string)
        - versionCount (number)

    .EXAMPLE
        New-DattoEDRRulesRulesExportPayload -Data @{} -WhatIf

        Shows the POST request to the /api/Rules/getRulesExportPayload endpoint without sending it

    .NOTES
        Endpoint : POST /api/Rules/getRulesExportPayload

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Rule/New-DattoEDRRulesRulesExportPayload.html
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

        $ResourceUri = "/api/Rules/getRulesExportPayload"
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
