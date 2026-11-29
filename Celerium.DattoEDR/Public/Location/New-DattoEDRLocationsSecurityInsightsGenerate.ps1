function New-DattoEDRLocationsSecurityInsightsGenerate {
<#
    .SYNOPSIS
        Manually trigger security insights generation for a location

    .DESCRIPTION
        The New-DattoEDRLocationsSecurityInsightsGenerate cmdlet invokes the POST method of the /api/Locations/{id}/security-insights/generate endpoint (Manually trigger security insights generation for a location)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Location id

    .EXAMPLE
        New-DattoEDRLocationsSecurityInsightsGenerate -Id '1234567890' -WhatIf

        Shows the POST request to the /api/Locations/{id}/security-insights/generate endpoint without sending it

    .NOTES
        Endpoint : POST /api/Locations/{id}/security-insights/generate

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Location/New-DattoEDRLocationsSecurityInsightsGenerate.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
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

        $ResourceUri = "/api/Locations/$([System.Uri]::EscapeDataString($Id))/security-insights/generate"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
