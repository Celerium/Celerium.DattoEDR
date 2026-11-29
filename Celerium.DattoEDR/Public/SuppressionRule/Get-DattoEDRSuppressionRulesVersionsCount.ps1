function Get-DattoEDRSuppressionRulesVersionsCount {
<#
    .SYNOPSIS
        Counts versions of SuppressionRule

    .DESCRIPTION
        The Get-DattoEDRSuppressionRulesVersionsCount cmdlet invokes the GET method of the /api/SuppressionRules/{id}/versions/count endpoint (Counts versions of SuppressionRule)

    .PARAMETER Id
        SuppressionRule id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRSuppressionRulesVersionsCount -Id '1234567890'

        Returns the result of the /api/SuppressionRules/{id}/versions/count endpoint

    .NOTES
        Endpoint : GET /api/SuppressionRules/{id}/versions/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRule/Get-DattoEDRSuppressionRulesVersionsCount.html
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

        $ResourceUri = "/api/SuppressionRules/$([System.Uri]::EscapeDataString($Id))/versions/count"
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
