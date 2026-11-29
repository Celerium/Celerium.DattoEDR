function Import-DattoEDRModuleSettings {
<#
    .SYNOPSIS
        Imports the DattoEDR BaseURI, API, & JSON configuration information to the current session

    .DESCRIPTION
        The Import-DattoEDRModuleSettings cmdlet imports the DattoEDR BaseURI, API, & JSON configuration
        information stored in the DattoEDR configuration file to the users current session

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.DattoEDR

        The DATTOEDR_BASE_URI & DATTOEDR_API_KEY environment variables are also supported and
        take precedence over the values stored in the configuration file

        The older mixed case DattoEDR_BASE_URI & DattoEDR_API_KEY names still work, they are only
        used when the uppercase variable is not set (the names are case sensitive on Linux & macOS)

    .PARAMETER DattoEDRConfigPath
        Define the location to store the DattoEDR configuration file

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.DattoEDR

    .PARAMETER DattoEDRConfigFile
        Define the name of the DattoEDR configuration file

        By default the configuration file is named:
            config.psd1

    .EXAMPLE
        Import-DattoEDRModuleSettings

        Validates that the configuration file created with the Export-DattoEDRModuleSettings cmdlet exists
        then imports the stored data into the current users session

        The default location of the DattoEDR configuration file is:
            $env:USERPROFILE\Celerium.DattoEDR\config.psd1

    .EXAMPLE
        Import-DattoEDRModuleSettings -DattoEDRConfigPath C:\Celerium.DattoEDR -DattoEDRConfigFile MyConfig.psd1

        Validates that the configuration file created with the Export-DattoEDRModuleSettings cmdlet exists
        then imports the stored data into the current users session

        The location of the DattoEDR configuration file in this example is:
            C:\Celerium.DattoEDR\MyConfig.psd1

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Internal/Import-DattoEDRModuleSettings.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Set')]
    Param (
        [Parameter()]
        [string]$DattoEDRConfigPath = $(Join-Path -Path $home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.DattoEDR"}else{".Celerium.DattoEDR"}) ),

        [Parameter()]
        [string]$DattoEDRConfigFile = 'config.psd1'
    )

    begin {

        $DattoEDRConfig = Join-Path -Path $DattoEDRConfigPath -ChildPath $DattoEDRConfigFile

        $ModuleVersion = if ($MyInvocation.MyCommand.Version) { $MyInvocation.MyCommand.Version.ToString() } else { '1.0.0' }

        switch ($PSVersionTable.PSEdition){
            'Core'      { $UserAgent = "Celerium.DattoEDR/$ModuleVersion - PowerShell/$($PSVersionTable.PSVersion) ($($PSVersionTable.Platform) $($PSVersionTable.OS))" }
            'Desktop'   { $UserAgent = "Celerium.DattoEDR/$ModuleVersion - WindowsPowerShell/$($PSVersionTable.PSVersion) ($($PSVersionTable.BuildVersion))" }
            default     { $UserAgent = "Celerium.DattoEDR/$ModuleVersion - PowerShell/$($PSVersionTable.PSVersion)" }
        }

    }

    process {

        Set-Variable -Name "DattoEDRModuleUserAgent"            -Value $UserAgent -Scope Global -Force
        Set-Variable -Name "DattoEDRModuleJSONConversionDepth"  -Value 100 -Scope Global -Force

        if (Test-Path -Path $DattoEDRConfig) {

            try {
                $TempConfig = Import-PowerShellDataFile -Path $DattoEDRConfig -ErrorAction Stop

                Set-Variable -Name "DattoEDRModuleBaseUri"           -Value $TempConfig.DattoEDRModuleBaseUri             -Option ReadOnly -Scope Global -Force
                Set-Variable -Name "DattoEDRModuleBaseUriComplete"   -Value $TempConfig.DattoEDRModuleBaseUriComplete     -Option ReadOnly -Scope Global -Force

                if ($TempConfig.DattoEDRModuleJSONConversionDepth) {
                    Set-Variable -Name "DattoEDRModuleJSONConversionDepth" -Value ([int]$TempConfig.DattoEDRModuleJSONConversionDepth) -Scope Global -Force
                }

                if ($TempConfig.DattoEDRModuleApiSecretKey) {
                    $SecretKey = ConvertTo-SecureString $TempConfig.DattoEDRModuleApiSecretKey
                    Set-Variable -Name "DattoEDRModuleApiSecretKey"  -Value $SecretKey -Option ReadOnly -Scope Global -Force
                }

                Write-Verbose "Celerium.DattoEDR Module configuration loaded successfully from [ $DattoEDRConfig ]"
            }
            catch {
                Write-Warning "The Celerium.DattoEDR Module configuration at [ $DattoEDRConfig ] could not be loaded - $($_.Exception.Message)"
            }
            finally {
                Remove-Variable -Name "TempConfig" -ErrorAction SilentlyContinue
            }

        }
        else {
            Write-Verbose "No configuration file found at [ $DattoEDRConfig ] run Add-DattoEDRAPIKey & Add-DattoEDRBaseURI to get started"
        }

        # Environment variables take precedence & are the recommended method for CI\CD, Linux, & macOS
        # The uppercase names are preferred, the older mixed case names are kept as a fallback
        $EnvBaseUri = if ($env:DATTOEDR_BASE_URI) { $env:DATTOEDR_BASE_URI } elseif ($env:DattoEDR_BASE_URI) { $env:DattoEDR_BASE_URI }
        $EnvApiKey  = if ($env:DATTOEDR_API_KEY) { $env:DATTOEDR_API_KEY } elseif ($env:DattoEDR_API_KEY) { $env:DattoEDR_API_KEY }

        if ($EnvBaseUri) {
            try { Add-DattoEDRBaseURI -BaseURI $EnvBaseUri }
            catch { Write-Warning "The DATTOEDR_BASE_URI environment variable is not valid - $($_.Exception.Message)" }
        }

        if ($EnvApiKey) {
            Add-DattoEDRAPIKey -ApiKey $EnvApiKey
        }

        $EnvBaseUri = $null
        $EnvApiKey  = $null

    }

    end {}

}
