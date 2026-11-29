function Get-DattoEDRSuppressionRulesOrganization {
<#
    .SYNOPSIS
        Fetches belongsTo relation organization

    .DESCRIPTION
        The Get-DattoEDRSuppressionRulesOrganization cmdlet invokes the GET method of the /api/SuppressionRules/{id}/organization endpoint (Fetches belongsTo relation organization)

    .PARAMETER Id
        SuppressionRule id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRSuppressionRulesOrganization -Id '1234567890'

        Returns the result of the /api/SuppressionRules/{id}/organization endpoint

    .NOTES
        Endpoint : GET /api/SuppressionRules/{id}/organization

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRule/Get-DattoEDRSuppressionRulesOrganization.html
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

        $ResourceUri = "/api/SuppressionRules/$([System.Uri]::EscapeDataString($Id))/organization"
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
