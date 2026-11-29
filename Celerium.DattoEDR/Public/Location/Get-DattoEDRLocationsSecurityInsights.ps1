function Get-DattoEDRLocationsSecurityInsights {
<#
    .SYNOPSIS
        Get latest security insights for a location

    .DESCRIPTION
        The Get-DattoEDRLocationsSecurityInsights cmdlet invokes the GET method of the /api/Locations/{id}/security-insights endpoint (Get latest security insights for a location)

    .PARAMETER Id
        Location id

    .EXAMPLE
        Get-DattoEDRLocationsSecurityInsights -Id '1234567890'

        Returns the result of the /api/Locations/{id}/security-insights endpoint

    .NOTES
        Endpoint : GET /api/Locations/{id}/security-insights

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Location/Get-DattoEDRLocationsSecurityInsights.html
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

        $ResourceUri = "/api/Locations/$([System.Uri]::EscapeDataString($Id))/security-insights"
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
