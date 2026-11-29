function Get-DattoEDRBaseURI {
<#
    .SYNOPSIS
        Shows the DattoEDR base URI

    .DESCRIPTION
        The Get-DattoEDRBaseURI cmdlet shows the DattoEDR base URI from
        the global variable

    .PARAMETER AndApiUri
        Also include the default API path (/api)

    .EXAMPLE
        Get-DattoEDRBaseURI

        Shows the DattoEDR base URI value defined in the global variable

    .EXAMPLE
        Get-DattoEDRBaseURI -AndApiUri

        Shows the DattoEDR base URI value with the default API path defined in the global variable

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Internal/Get-DattoEDRBaseURI.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Index')]
    Param (
        [Parameter(Mandatory = $false)]
        [switch]$AndApiUri
    )

    begin {}

    process {

        if ([bool]$DattoEDRModuleBaseUri) {
            if ($AndApiUri) { $DattoEDRModuleBaseUriComplete }
            else { $DattoEDRModuleBaseUri }
        }
        else { Write-Warning "The DattoEDR base URI is not set. Run Add-DattoEDRBaseURI to set the base URI." }

    }

    end {}

}
