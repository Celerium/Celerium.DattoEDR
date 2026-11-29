function Get-DattoEDRModuleSettings {
<#
    .SYNOPSIS
        Gets the saved DattoEDR configuration settings

    .DESCRIPTION
        The Get-DattoEDRModuleSettings cmdlet gets the saved DattoEDR configuration settings
        from the local system

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.DattoEDR

    .PARAMETER DattoEDRConfigPath
        Define the location to store the DattoEDR configuration file

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.DattoEDR

    .PARAMETER DattoEDRConfigFile
        Define the name of the DattoEDR configuration file

        By default the configuration file is named:
            config.psd1

    .PARAMETER OpenConfigFile
        Opens the DattoEDR configuration file

    .EXAMPLE
        Get-DattoEDRModuleSettings

        Gets the contents of the configuration file that was created with the
        Export-DattoEDRModuleSettings

        The default location of the DattoEDR configuration file is:
            $env:USERPROFILE\Celerium.DattoEDR\config.psd1

    .EXAMPLE
        Get-DattoEDRModuleSettings -DattoEDRConfigPath C:\Celerium.DattoEDR -DattoEDRConfigFile MyConfig.psd1 -OpenConfFile

        Opens the configuration file from the defined location in the default editor

        The location of the DattoEDR configuration file in this example is:
            C:\Celerium.DattoEDR\MyConfig.psd1

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Internal/Get-DattoEDRModuleSettings.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Index')]
    Param (
        [Parameter()]
        [string]$DattoEDRConfigPath = $(Join-Path -Path $home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.DattoEDR"}else{".Celerium.DattoEDR"}) ),

        [Parameter()]
        [string]$DattoEDRConfigFile = 'config.psd1',

        [Parameter()]
        [switch]$OpenConfigFile
    )

    begin {
        $DattoEDRConfig = Join-Path -Path $DattoEDRConfigPath -ChildPath $DattoEDRConfigFile
    }

    process {

        if (Test-Path -Path $DattoEDRConfig) {

            if($OpenConfigFile) {
                Invoke-Item -Path $DattoEDRConfig
            }
            else{
                Import-LocalizedData -BaseDirectory $DattoEDRConfigPath -Filename $DattoEDRConfigFile
            }

        }
        else{
            Write-Verbose "No configuration file found at [ $DattoEDRConfig ]"
        }

    }

    end {}

}