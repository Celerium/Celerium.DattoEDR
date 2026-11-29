function Get-DattoEDRSuppressionRuleVersionsSuppressionRule {
<#
    .SYNOPSIS
        Fetches belongsTo relation suppression_rule

    .DESCRIPTION
        The Get-DattoEDRSuppressionRuleVersionsSuppressionRule cmdlet invokes the GET method of the /api/SuppressionRuleVersions/{id}/suppression_rule endpoint (Fetches belongsTo relation suppression_rule)

    .PARAMETER Id
        SuppressionRuleVersion id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRSuppressionRuleVersionsSuppressionRule -Id '1234567890'

        Returns the result of the /api/SuppressionRuleVersions/{id}/suppression_rule endpoint

    .NOTES
        Endpoint : GET /api/SuppressionRuleVersions/{id}/suppression_rule

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRuleVersion/Get-DattoEDRSuppressionRuleVersionsSuppressionRule.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [bool]$Refresh
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/SuppressionRuleVersions/$([System.Uri]::EscapeDataString($Id))/suppression_rule"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-DattoEDRRequest @InvokeParams

    }

    end {}

}
