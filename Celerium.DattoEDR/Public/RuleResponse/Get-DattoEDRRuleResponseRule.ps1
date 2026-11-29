function Get-DattoEDRRuleResponseRule {
<#
    .SYNOPSIS
        Fetches belongsTo relation rule

    .DESCRIPTION
        The Get-DattoEDRRuleResponseRule cmdlet invokes the GET method of the /api/RuleResponse/{id}/rule endpoint (Fetches belongsTo relation rule)

    .PARAMETER Id
        RuleResponse id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRRuleResponseRule -Id '1234567890'

        Returns the result of the /api/RuleResponse/{id}/rule endpoint

    .NOTES
        Endpoint : GET /api/RuleResponse/{id}/rule

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RuleResponse/Get-DattoEDRRuleResponseRule.html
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

        $ResourceUri = "/api/RuleResponse/$([System.Uri]::EscapeDataString($Id))/rule"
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
