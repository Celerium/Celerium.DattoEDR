function Export-DattoEDRModuleSettings {
<#
    .SYNOPSIS
        Exports the DattoEDR BaseURI, API, & JSON configuration information to file

    .DESCRIPTION
        The Export-DattoEDRModuleSettings cmdlet exports the DattoEDR BaseURI, API, & JSON configuration information to file

        Making use of PowerShell's System.Security.SecureString type, exporting module settings encrypts your API token in a format
        that can only be unencrypted with the your Windows account as this encryption is tied to your user principal
        This means that you cannot copy your configuration file to another computer or user account and expect it to work

        On Linux & macOS the SecureString is NOT encrypted, it is recommended to use the DATTOEDR_BASE_URI &
        DATTOEDR_API_KEY environment variables or a secret store instead

    .PARAMETER DattoEDRConfigPath
        Define the location to store the DattoEDR configuration file

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.DattoEDR

    .PARAMETER DattoEDRConfigFile
        Define the name of the DattoEDR configuration file

        By default the configuration file is named:
            config.psd1

    .EXAMPLE
        Export-DattoEDRModuleSettings

        Validates that the BaseURI, API, and JSON depth are set then exports their values
        to the current user's DattoEDR configuration file located at:
            $env:USERPROFILE\Celerium.DattoEDR\config.psd1

    .EXAMPLE
        Export-DattoEDRModuleSettings -DattoEDRConfigPath C:\Celerium.DattoEDR -DattoEDRConfigFile MyConfig.psd1

        Validates that the BaseURI, API, and JSON depth are set then exports their values
        to the current user's DattoEDR configuration file located at:
            C:\Celerium.DattoEDR\MyConfig.psd1

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Internal/Export-DattoEDRModuleSettings.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Set')]
    Param (
        [Parameter()]
        [string]$DattoEDRConfigPath = $(Join-Path -Path $home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.DattoEDR"}else{".Celerium.DattoEDR"}) ),

        [Parameter()]
        [string]$DattoEDRConfigFile = 'config.psd1'
    )

    begin {}

    process {

        if ($IsWindows -or $PSEdition -eq 'Desktop') {
            Write-Verbose "Secrets are stored using the Windows Data Protection API (DPAPI)"
        }
        else {
            Write-Warning "DPAPI provides user context encryption in Windows but NOT in other operating systems like Linux or UNIX. It is recommended to use the DATTOEDR_BASE_URI & DATTOEDR_API_KEY environment variables or a more secure & cross-platform storage method"
        }

        $DattoEDRConfig = Join-Path -Path $DattoEDRConfigPath -ChildPath $DattoEDRConfigFile

        $GlobalModuleVariables = @('DattoEDRModuleBaseUri', 'DattoEDRModuleBaseUriComplete', 'DattoEDRModuleApiSecretKey', 'DattoEDRModuleJSONConversionDepth')

        $MissingVariables = foreach ($GlobalVariable in $GlobalModuleVariables) {
            if (-not (Get-Variable -Name $GlobalVariable -ErrorAction SilentlyContinue)) { $GlobalVariable }
        }

        if ($MissingVariables) {
            throw "Failed to export DattoEDR Module settings, the required module variables [ $($MissingVariables -join ', ') ] are not set"
        }

        $SecureString = $DattoEDRModuleApiSecretKey | ConvertFrom-SecureString

        if ($IsWindows -or $PSEdition -eq 'Desktop') {
            New-Item -Path $DattoEDRConfigPath -ItemType Directory -Force | ForEach-Object { $_.Attributes = $_.Attributes -bor "Hidden" }
        }
        else {
            New-Item -Path $DattoEDRConfigPath -ItemType Directory -Force > $null
        }

@"
@{
    DattoEDRModuleBaseUri             = '$($DattoEDRModuleBaseUri -replace "'","''")'
    DattoEDRModuleBaseUriComplete     = '$($DattoEDRModuleBaseUriComplete -replace "'","''")'
    DattoEDRModuleApiSecretKey        = '$SecureString'
    DattoEDRModuleJSONConversionDepth = '$DattoEDRModuleJSONConversionDepth'
}
"@ | Out-File -FilePath $DattoEDRConfig -Force

    }

    end {}

}
