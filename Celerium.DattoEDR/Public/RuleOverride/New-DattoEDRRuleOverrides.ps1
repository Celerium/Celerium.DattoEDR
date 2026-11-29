function New-DattoEDRRuleOverrides {
<#
    .SYNOPSIS
        Save override for a rule (severity and/or action)

    .DESCRIPTION
        The New-DattoEDRRuleOverrides cmdlet invokes the POST method of the /api/RuleOverrides endpoint (Save override for a rule (severity and/or action))

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - actionOverride (string)
        - id (string)
        - overriddenAt (string)
        - overriddenBy (string)
        - severityOverride (string)

    .EXAMPLE
        New-DattoEDRRuleOverrides -Data @{} -WhatIf

        Shows the POST request to the /api/RuleOverrides endpoint without sending it

    .NOTES
        Endpoint : POST /api/RuleOverrides

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RuleOverride/New-DattoEDRRuleOverrides.html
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

        $ResourceUri = "/api/RuleOverrides"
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
