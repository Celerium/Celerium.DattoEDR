function Get-DattoEDRRuleVersionsRule {
<#
    .SYNOPSIS
        Fetches belongsTo relation rule

    .DESCRIPTION
        The Get-DattoEDRRuleVersionsRule cmdlet invokes the GET method of the /api/RuleVersions/{id}/rule endpoint (Fetches belongsTo relation rule)

    .PARAMETER Id
        RuleVersion id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRRuleVersionsRule -Id '1234567890'

        Returns the result of the /api/RuleVersions/{id}/rule endpoint

    .NOTES
        Endpoint : GET /api/RuleVersions/{id}/rule

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RuleVersion/Get-DattoEDRRuleVersionsRule.html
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

        $ResourceUri = "/api/RuleVersions/$([System.Uri]::EscapeDataString($Id))/rule"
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
