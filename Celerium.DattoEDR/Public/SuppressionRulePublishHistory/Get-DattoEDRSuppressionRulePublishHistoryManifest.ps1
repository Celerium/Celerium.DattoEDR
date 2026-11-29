function Get-DattoEDRSuppressionRulePublishHistoryManifest {
<#
    .SYNOPSIS
        Calls the GET method of the /api/SuppressionRulePublishHistory/{id}/getManifest endpoint

    .DESCRIPTION
        The Get-DattoEDRSuppressionRulePublishHistoryManifest cmdlet invokes the GET method of the /api/SuppressionRulePublishHistory/{id}/getManifest endpoint (Calls the /api/SuppressionRulePublishHistory/{id}/getManifest endpoint)

    .PARAMETER Id
        SuppressionRulePublishHistory id

    .EXAMPLE
        Get-DattoEDRSuppressionRulePublishHistoryManifest -Id '1234567890'

        Returns the result of the /api/SuppressionRulePublishHistory/{id}/getManifest endpoint

    .NOTES
        Endpoint : GET /api/SuppressionRulePublishHistory/{id}/getManifest

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRulePublishHistory/Get-DattoEDRSuppressionRulePublishHistoryManifest.html
#>

    [CmdletBinding()]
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

        $ResourceUri = "/api/SuppressionRulePublishHistory/$([System.Uri]::EscapeDataString($Id))/getManifest"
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
