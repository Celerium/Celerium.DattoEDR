function Get-DattoEDRAPIKey {
<#
    .SYNOPSIS
        Gets the DattoEDR API token

    .DESCRIPTION
        The Get-DattoEDRAPIKey cmdlet gets the DattoEDR API token from
        the global variable

        By default the token is returned as a SecureString

    .PARAMETER AsPlainText
        Decrypt and return the API token in plain text

    .EXAMPLE
        Get-DattoEDRAPIKey

        Gets the API token and returns it as a SecureString

    .EXAMPLE
        Get-DattoEDRAPIKey -AsPlainText

        Gets the API token and returns it as plain text

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Internal/Get-DattoEDRAPIKey.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Index')]
    Param (
        [Parameter(Mandatory = $false)]
        [switch]$AsPlainText
    )

    begin {}

    process {

        try {

            if ($DattoEDRModuleApiSecretKey) {

                if ($AsPlainText) {
                    $BSTR = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($DattoEDRModuleApiSecretKey)
                    [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($BSTR)
                }
                else { $DattoEDRModuleApiSecretKey }

            }
            else { Write-Warning "The DattoEDR API token is not set. Run Add-DattoEDRAPIKey to set the API token" }

        }
        catch {
            Write-Error $_
        }
        finally {
            if ($BSTR) { [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($BSTR) }
        }

    }

    end {}

}
