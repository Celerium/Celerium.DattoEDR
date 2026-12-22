function Remove-DattoEDRModuleSettings {
<#
    .SYNOPSIS
        Removes the stored DattoEDR configuration folder

    .DESCRIPTION
        The Remove-DattoEDRModuleSettings cmdlet removes the DattoEDR folder and its files
        This cmdlet also has the option to remove sensitive DattoEDR variables as well

        By default configuration files are stored in the following location and will be removed:
            $env:USERPROFILE\Celerium.DattoEDR

    .PARAMETER DattoEDRConfigPath
        Define the location of the DattoEDR configuration folder

        By default the configuration folder is located at:
            $env:USERPROFILE\Celerium.DattoEDR

    .PARAMETER AndVariables
        Define if sensitive DattoEDR variables should be removed as well

        By default the variables are not removed

    .EXAMPLE
        Remove-DattoEDRModuleSettings

        Checks to see if the default configuration folder exists and removes it if it does

        The default location of the DattoEDR configuration folder is:
            $env:USERPROFILE\Celerium.DattoEDR

    .EXAMPLE
        Remove-DattoEDRModuleSettings -DattoEDRConfigPath C:\Celerium.DattoEDR -AndVariables

        Checks to see if the defined configuration folder exists and removes it if it does
        If sensitive DattoEDR variables exist then they are removed as well

        The location of the DattoEDR configuration folder in this example is:
            C:\Celerium.DattoEDR

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Internal/Remove-DattoEDRModuleSettings.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Destroy',SupportsShouldProcess, ConfirmImpact = 'None')]
    Param (
        [Parameter()]
        [string]$DattoEDRConfigPath = $(Join-Path -Path $home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.DattoEDR"}else{".Celerium.DattoEDR"}) ),

        [Parameter()]
        [switch]$AndVariables
    )

    begin {}

    process {

        if(Test-Path $DattoEDRConfigPath)  {

            if ($PSCmdlet.ShouldProcess($DattoEDRConfigPath, 'Remove the Celerium.DattoEDR configuration folder')) {

                try {
                    Remove-Item -Path $DattoEDRConfigPath -Recurse -Force -ErrorAction Stop
                }
                catch {
                    Write-Error "The Celerium.DattoEDR configuration folder could not be removed from [ $DattoEDRConfigPath ]: $($_.Exception.Message)"
                    return
                }

                if ($AndVariables) {
                    Remove-DattoEDRAPIKey
                    Remove-DattoEDRBaseURI
                }

                if (!(Test-Path $DattoEDRConfigPath)) {
                    Write-Output "The Celerium.DattoEDR configuration folder has been removed successfully from [ $DattoEDRConfigPath ]"
                }
                else {
                    Write-Error "The Celerium.DattoEDR configuration folder could not be removed from [ $DattoEDRConfigPath ]"
                }

            }

        }
        else {
            Write-Warning "No configuration folder found at [ $DattoEDRConfigPath ]"
        }

    }

    end {}

}