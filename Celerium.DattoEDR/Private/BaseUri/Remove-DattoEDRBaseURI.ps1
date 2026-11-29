function Remove-DattoEDRBaseURI {
<#
    .SYNOPSIS
        Removes the DattoEDR base URI global variable

    .DESCRIPTION
        The Remove-DattoEDRBaseURI cmdlet removes the DattoEDR base URI from
        the global variable

    .EXAMPLE
        Remove-DattoEDRBaseURI

        Removes the DattoEDR base URI value from the global variable

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Internal/Remove-DattoEDRBaseURI.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Destroy', SupportsShouldProcess, ConfirmImpact = 'None')]
    Param ()

    begin {}

    process {

        switch ([bool]$DattoEDRModuleBaseUri) {

            $true   {
                if ($PSCmdlet.ShouldProcess('DattoEDRModuleBaseUri')) {
                    Remove-Variable -Name "DattoEDRModuleBaseUri" -Scope Global -Force
                    Remove-Variable -Name "DattoEDRModuleBaseUriComplete" -Scope Global -Force
                }
            }
            $false  { Write-Warning "The DattoEDR base URI variable is not set. Nothing to remove" }

        }

    }

    end {}

}