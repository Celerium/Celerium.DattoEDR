function Get-DattoEDRRuleActionsAuthor {
<#
    .SYNOPSIS
        Fetches belongsTo relation author

    .DESCRIPTION
        The Get-DattoEDRRuleActionsAuthor cmdlet invokes the GET method of the /api/RuleActions/{id}/author endpoint (Fetches belongsTo relation author)

    .PARAMETER Id
        RuleAction id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRRuleActionsAuthor -Id '1234567890'

        Returns the result of the /api/RuleActions/{id}/author endpoint

    .NOTES
        Endpoint : GET /api/RuleActions/{id}/author

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RuleAction/Get-DattoEDRRuleActionsAuthor.html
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

        $ResourceUri = "/api/RuleActions/$([System.Uri]::EscapeDataString($Id))/author"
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
