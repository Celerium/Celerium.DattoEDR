function Remove-DattoEDRAPIKey {
<#
    .SYNOPSIS
        Removes the API token from the global variables

    .DESCRIPTION
        The Remove-DattoEDRAPIKey cmdlet removes the API token
        from the global variables

    .EXAMPLE
        Remove-DattoEDRAPIKey

        Removes the API token from the global variables

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Internal/Remove-DattoEDRAPIKey.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Destroy', SupportsShouldProcess, ConfirmImpact = 'None')]
    Param ()

    begin {}

    process {

        if ([bool]$DattoEDRModuleApiSecretKey) {
            if ($PSCmdlet.ShouldProcess('DattoEDRModuleApiSecretKey')) {
                Remove-Variable -Name 'DattoEDRModuleApiSecretKey' -Scope Global -Force -ErrorAction SilentlyContinue
            }
        }
        else { Write-Warning "The DattoEDR API token is not set. Nothing to remove" }

    }

    end {}

}
