function Get-DattoEDRRuleDetailsVersionsCount {
<#
    .SYNOPSIS
        Counts versions of RuleDetail

    .DESCRIPTION
        The Get-DattoEDRRuleDetailsVersionsCount cmdlet invokes the GET method of the /api/RuleDetails/{id}/versions/count endpoint (Counts versions of RuleDetail)

    .PARAMETER Id
        RuleDetail id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRRuleDetailsVersionsCount -Id '1234567890'

        Returns the result of the /api/RuleDetails/{id}/versions/count endpoint

    .NOTES
        Endpoint : GET /api/RuleDetails/{id}/versions/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RuleDetail/Get-DattoEDRRuleDetailsVersionsCount.html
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

        $ResourceUri = "/api/RuleDetails/$([System.Uri]::EscapeDataString($Id))/versions/count"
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
