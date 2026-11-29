function Get-DattoEDRRuleDetailsActionsCount {
<#
    .SYNOPSIS
        Counts actions of RuleDetail

    .DESCRIPTION
        The Get-DattoEDRRuleDetailsActionsCount cmdlet invokes the GET method of the /api/RuleDetails/{id}/actions/count endpoint (Counts actions of RuleDetail)

    .PARAMETER Id
        RuleDetail id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRRuleDetailsActionsCount -Id '1234567890'

        Returns the result of the /api/RuleDetails/{id}/actions/count endpoint

    .NOTES
        Endpoint : GET /api/RuleDetails/{id}/actions/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RuleDetail/Get-DattoEDRRuleDetailsActionsCount.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/RuleDetails/$([System.Uri]::EscapeDataString($Id))/actions/count"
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
