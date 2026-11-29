function Get-DattoEDRRulePublishHistoryAuthor {
<#
    .SYNOPSIS
        Fetches belongsTo relation author

    .DESCRIPTION
        The Get-DattoEDRRulePublishHistoryAuthor cmdlet invokes the GET method of the /api/RulePublishHistory/{id}/author endpoint (Fetches belongsTo relation author)

    .PARAMETER Id
        RulePublishHistory id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRRulePublishHistoryAuthor -Id '1234567890'

        Returns the result of the /api/RulePublishHistory/{id}/author endpoint

    .NOTES
        Endpoint : GET /api/RulePublishHistory/{id}/author

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RulePublishHistory/Get-DattoEDRRulePublishHistoryAuthor.html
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

        $ResourceUri = "/api/RulePublishHistory/$([System.Uri]::EscapeDataString($Id))/author"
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
