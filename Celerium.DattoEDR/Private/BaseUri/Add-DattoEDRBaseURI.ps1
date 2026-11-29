function Add-DattoEDRBaseURI {
<#
    .SYNOPSIS
        Sets the base URI for the DattoEDR API connection

    .DESCRIPTION
        The Add-DattoEDRBaseURI cmdlet sets the base URI which is used
        to construct the full URI for all API calls

        Only the scheme and host of the console URL are kept, the API paths such as
        /api/Agents are added by each function

    .PARAMETER BaseURI
        Sets the base URI for the DattoEDR API connection

        This is the URL of your DattoEDR console (tenant) and must use https

        Example: https://example.infocyte.com

    .EXAMPLE
        Add-DattoEDRBaseURI -BaseURI 'https://example.infocyte.com'

        The base URI will use https://example.infocyte.com

    .EXAMPLE
        'https://example.infocyte.com/api' | Add-DattoEDRBaseURI

        The base URI is passed in from the pipeline and only the scheme & host are kept
        https://example.infocyte.com

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Internal/Add-DattoEDRBaseURI.html
#>

    [CmdletBinding(DefaultParameterSetName = 'CustomUri')]
    [Alias('Set-DattoEDRBaseURI')]
    Param (
        [Parameter(Mandatory = $true, ValueFromPipeline = $true, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string]$BaseURI
    )

    begin {}

    process {

        $ParsedUri = $null
        if (-not [System.Uri]::TryCreate($BaseURI.Trim(), [System.UriKind]::Absolute, [ref]$ParsedUri) -or $ParsedUri.Scheme -ne 'https') {
            throw "The base URI [ $BaseURI ] is not valid, it must be an absolute https url such as https://example.infocyte.com"
        }

        $NormalizedUri = $ParsedUri.GetLeftPart([System.UriPartial]::Authority)

        Write-Verbose "Using URI: [ $NormalizedUri ]"
        Set-Variable -Name 'DattoEDRModuleBaseUri'           -Value $NormalizedUri                       -Option ReadOnly -Scope Global -Force
        Set-Variable -Name 'DattoEDRModuleBaseUriComplete'   -Value ($NormalizedUri + '/api')            -Option ReadOnly -Scope Global -Force

    }

    end {}

}
