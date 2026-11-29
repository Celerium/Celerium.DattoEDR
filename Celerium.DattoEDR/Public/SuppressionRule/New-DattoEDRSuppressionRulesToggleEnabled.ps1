function New-DattoEDRSuppressionRulesToggleEnabled {
<#
    .SYNOPSIS
        Calls the POST method of the /api/SuppressionRules/toggleEnabled endpoint

    .DESCRIPTION
        The New-DattoEDRSuppressionRulesToggleEnabled cmdlet invokes the POST method of the /api/SuppressionRules/toggleEnabled endpoint (Calls the /api/SuppressionRules/toggleEnabled endpoint)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - active (boolean)
        - alertId (string)
        - createdBy (string)
        - createdOn (string)
        - deleted (boolean)
        - description (string)
        - id (string)
        - locationId (string)
        - name (string)
        - organizationId (string)
        - updatedBy (string)
        - updatedOn (string)
        - versionCount (number)

    .EXAMPLE
        New-DattoEDRSuppressionRulesToggleEnabled -Data @{} -WhatIf

        Shows the POST request to the /api/SuppressionRules/toggleEnabled endpoint without sending it

    .NOTES
        Endpoint : POST /api/SuppressionRules/toggleEnabled

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRule/New-DattoEDRSuppressionRulesToggleEnabled.html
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

        $ResourceUri = "/api/SuppressionRules/toggleEnabled"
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
