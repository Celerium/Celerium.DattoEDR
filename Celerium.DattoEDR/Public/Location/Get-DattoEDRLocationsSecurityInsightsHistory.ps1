function Get-DattoEDRLocationsSecurityInsightsHistory {
<#
    .SYNOPSIS
        Get security insights history for a location

    .DESCRIPTION
        The Get-DattoEDRLocationsSecurityInsightsHistory cmdlet invokes the GET method of the /api/Locations/{id}/security-insights/history endpoint (Get security insights history for a location)

    .PARAMETER Id
        Location id

    .PARAMETER Days
        Number of days of history to retrieve (default: 180)

    .EXAMPLE
        Get-DattoEDRLocationsSecurityInsightsHistory -Id '1234567890'

        Returns the result of the /api/Locations/{id}/security-insights/history endpoint

    .NOTES
        Endpoint : GET /api/Locations/{id}/security-insights/history

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Location/Get-DattoEDRLocationsSecurityInsightsHistory.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [double]$Days
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Locations/$([System.Uri]::EscapeDataString($Id))/security-insights/history"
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
