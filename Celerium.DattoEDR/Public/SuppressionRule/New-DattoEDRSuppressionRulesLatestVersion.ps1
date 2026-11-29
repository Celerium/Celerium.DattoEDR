function New-DattoEDRSuppressionRulesLatestVersion {
<#
    .SYNOPSIS
        gets the latest version for a suppression rule

    .DESCRIPTION
        The New-DattoEDRSuppressionRulesLatestVersion cmdlet invokes the POST method of the /api/SuppressionRules/{id}/latestVersion endpoint (gets the latest version for a suppression rule)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        SuppressionRule id

    .EXAMPLE
        New-DattoEDRSuppressionRulesLatestVersion -Id '1234567890' -WhatIf

        Shows the POST request to the /api/SuppressionRules/{id}/latestVersion endpoint without sending it

    .NOTES
        Endpoint : POST /api/SuppressionRules/{id}/latestVersion

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRule/New-DattoEDRSuppressionRulesLatestVersion.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/SuppressionRules/$([System.Uri]::EscapeDataString($Id))/latestVersion"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
