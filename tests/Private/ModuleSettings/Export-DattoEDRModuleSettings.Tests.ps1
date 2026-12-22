<#
.NOTES
    Copyright 1990-2025 Celerium

    NAME: Export-DattoEDRModuleSettings.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the Export, Import, Get, & Remove DattoEDRModuleSettings functions

.DESCRIPTION
    Pester tests for the module settings functions

    The SecureString encryption cmdlets are mocked so that the tests behave the same on
    Windows, Linux, & macOS. A real DPAPI round trip is only tested on Windows

.PARAMETER ModuleName
    The name of the local module to import

.PARAMETER Version
    The version of the local module to import

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Allowed values:
        'built', 'notBuilt'

.LINK
    https://celerium.org

#>

#Requires -Version 5.1
#Requires -Modules @{ ModuleName='Pester'; ModuleVersion='6.0.0' }

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$ModuleName = 'Celerium.DattoEDR',

    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string]$Version,

    [Parameter(Mandatory=$true)]
    [ValidateSet('built','notBuilt')]
    [string]$BuildTarget
)

BeforeAll {
    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget

    $ExportPath = Join-Path -Path ([System.IO.Path]::GetTempPath()) -ChildPath "Celerium.DattoEDR_Test_$([guid]::NewGuid().ToString('N'))"
}

AfterAll {
    if (Test-Path -Path $ExportPath) { Remove-Item -Path $ExportPath -Recurse -Force }
    Remove-TestModule -ModuleName $ModuleName
}

BeforeDiscovery {
    $PesterTestName = (Get-Item -Path $PSCommandPath).Name
    $IsWindowsPlatform = ($PSEdition -eq 'Desktop' -or $IsWindows)
}

Describe "Testing the module settings functions with [ $PesterTestName ]" -Tag @('moduleSettings') {

    BeforeEach {
        Remove-DattoEDRAPIKey -WarningAction SilentlyContinue
        Remove-DattoEDRBaseURI -WarningAction SilentlyContinue
        if (Test-Path -Path $ExportPath) { Remove-Item -Path $ExportPath -Recurse -Force }

        Mock ConvertFrom-SecureString -ModuleName $ModuleName { 'ENCRYPTEDVALUE' }
        Mock ConvertTo-SecureString -ModuleName $ModuleName { Microsoft.PowerShell.Security\ConvertTo-SecureString @PesterBoundParameters }
        Mock ConvertTo-SecureString -ModuleName $ModuleName -ParameterFilter { -not $AsPlainText } {
            Microsoft.PowerShell.Security\ConvertTo-SecureString -String 'restored-token' -AsPlainText -Force
        }
    }

    Context "[ Export-DattoEDRModuleSettings ] testing function" {

        It "Throws when the required settings are not set" {
            { Export-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath -WarningAction SilentlyContinue } | Should -Throw '*not set*'
            Test-Path -Path $ExportPath | Should -BeFalse
        }

        It "Should export successfully" {
            Add-DattoEDRBaseURI -BaseUri 'https://example.DattoEDR.net'
            Add-DattoEDRAPIKey -ApiKey '12345'
            Export-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath -WarningAction SilentlyContinue
            Join-Path -Path $ExportPath -ChildPath 'config.psd1' | Should -Exist
        }

        It "Configuration directory should be hidden on Windows" -Skip:(-not $IsWindowsPlatform) {
            Add-DattoEDRBaseURI -BaseUri 'https://example.DattoEDR.net'
            Add-DattoEDRAPIKey -ApiKey '12345'
            Export-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath -WarningAction SilentlyContinue
            (Get-Item -Path $ExportPath -Force).Attributes | Should -BeLike '*Hidden*'
        }

        It "Configuration file should contain required values & no plain text token" {
            Add-DattoEDRBaseURI -BaseUri 'https://example.DattoEDR.net'
            Add-DattoEDRAPIKey -ApiKey 'plain-text-token'
            Export-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath -WarningAction SilentlyContinue

            $ConfigFile = Import-PowerShellDataFile -Path (Join-Path -Path $ExportPath -ChildPath 'config.psd1')
            $ConfigFile.DattoEDRModuleBaseUri                | Should -Be 'https://example.DattoEDR.net'
            $ConfigFile.DattoEDRModuleBaseUriComplete        | Should -Be 'https://example.DattoEDR.net/api'
            $ConfigFile.DattoEDRModuleApiSecretKey           | Should -Be 'ENCRYPTEDVALUE'
            $ConfigFile.DattoEDRModuleJSONConversionDepth    | Should -Not -BeNullOrEmpty

            Get-Content -Path (Join-Path -Path $ExportPath -ChildPath 'config.psd1') -Raw | Should -Not -Match 'plain-text-token'
        }

        It "Uses a custom configuration file name" {
            Add-DattoEDRBaseURI -BaseUri 'https://example.DattoEDR.net'
            Add-DattoEDRAPIKey -ApiKey '12345'
            Export-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath -DattoEDRConfigFile 'MyConfig.psd1' -WarningAction SilentlyContinue
            Join-Path -Path $ExportPath -ChildPath 'MyConfig.psd1' | Should -Exist
        }

    }

    Context "[ Get-DattoEDRModuleSettings ] testing function" {

        It "Returns nothing when there is no configuration file" {
            Get-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath | Should -BeNullOrEmpty
        }

        It "Returns the stored configuration" {
            Add-DattoEDRBaseURI -BaseUri 'https://example.DattoEDR.net'
            Add-DattoEDRAPIKey -ApiKey '12345'
            Export-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath -WarningAction SilentlyContinue

            (Get-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath).DattoEDRModuleBaseUri | Should -Be 'https://example.DattoEDR.net'
        }

    }

    Context "[ Import-DattoEDRModuleSettings ] testing function" {

        It "Sets the user agent & JSON depth when there is no configuration file" {
            Import-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath
            $DattoEDRModuleUserAgent | Should -Match '^Celerium.DattoEDR/'
            $DattoEDRModuleJSONConversionDepth | Should -Be 100
        }

        It "Imports the stored configuration" {
            Add-DattoEDRBaseURI -BaseUri 'https://example.DattoEDR.net'
            Add-DattoEDRAPIKey -ApiKey '12345'
            Export-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath -WarningAction SilentlyContinue

            Remove-DattoEDRAPIKey
            Remove-DattoEDRBaseURI
            Import-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath

            Get-DattoEDRBaseURI | Should -Be 'https://example.DattoEDR.net'
            Get-DattoEDRAPIKey -AsPlainText | Should -Be 'restored-token'
        }

        It "Warns instead of failing when the configuration file is corrupt" {
            New-Item -Path $ExportPath -ItemType Directory -Force > $null
            Set-Content -Path (Join-Path -Path $ExportPath -ChildPath 'config.psd1') -Value 'this is not a data file'
            Import-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath -WarningVariable importWarning -WarningAction SilentlyContinue
            $ImportWarning | Should -Not -BeNullOrEmpty
        }

        It "Uses the environment variables" {
            $Saved = Save-TestEnvironment
            try {
                Clear-TestEnvironment
                $env:DATTOEDR_BASE_URI  = 'https://env.DattoEDR.net/'
                $env:DATTOEDR_API_KEY   = 'env-token'
                Import-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath

                Get-DattoEDRBaseURI | Should -Be 'https://env.DattoEDR.net'
                Get-DattoEDRAPIKey -AsPlainText | Should -Be 'env-token'
            }
            finally { Restore-TestEnvironment -Saved $Saved }
        }

        It "Still uses the older mixed case environment variables" {
            $Saved = Save-TestEnvironment
            try {
                Clear-TestEnvironment
                [Environment]::SetEnvironmentVariable('DattoEDR_BASE_URI', 'https://legacy.DattoEDR.net/')
                [Environment]::SetEnvironmentVariable('DattoEDR_API_KEY', 'legacy-token')
                Import-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath

                Get-DattoEDRBaseURI | Should -Be 'https://legacy.DattoEDR.net'
                Get-DattoEDRAPIKey -AsPlainText | Should -Be 'legacy-token'
            }
            finally { Restore-TestEnvironment -Saved $Saved }
        }

        # Environment variable names are case insensitive on Windows, both names are the same variable there
        It "Prefers the uppercase environment variables over the older names" -Skip:$IsWindowsPlatform {
            $Saved = Save-TestEnvironment
            try {
                Clear-TestEnvironment
                [Environment]::SetEnvironmentVariable('DATTOEDR_BASE_URI', 'https://upper.DattoEDR.net')
                [Environment]::SetEnvironmentVariable('DATTOEDR_API_KEY', 'upper-token')
                [Environment]::SetEnvironmentVariable('DattoEDR_BASE_URI', 'https://legacy.DattoEDR.net')
                [Environment]::SetEnvironmentVariable('DattoEDR_API_KEY', 'legacy-token')
                Import-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath

                Get-DattoEDRBaseURI | Should -Be 'https://upper.DattoEDR.net'
                Get-DattoEDRAPIKey -AsPlainText | Should -Be 'upper-token'
            }
            finally { Restore-TestEnvironment -Saved $Saved }
        }

        It "Warns when the base uri environment variable is not valid" {
            $Saved = Save-TestEnvironment
            try {
                Clear-TestEnvironment
                Remove-DattoEDRBaseURI -WarningAction SilentlyContinue
                $env:DATTOEDR_BASE_URI = 'http://insecure.example.org'
                Import-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath -WarningVariable envWarning -WarningAction SilentlyContinue
                $EnvWarning | Should -Not -BeNullOrEmpty
                Get-DattoEDRBaseURI -WarningAction SilentlyContinue | Should -BeNullOrEmpty
            }
            finally { Restore-TestEnvironment -Saved $Saved }
        }

    }

    Context "[ Remove-DattoEDRModuleSettings ] testing function" {

        It "Warns when the configuration folder does not exist" {
            Remove-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath -WarningVariable removeWarning -WarningAction SilentlyContinue
            $RemoveWarning | Should -Not -BeNullOrEmpty
        }

        It "Honors -WhatIf" {
            New-Item -Path $ExportPath -ItemType Directory -Force > $null
            Remove-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath -WhatIf
            Test-Path -Path $ExportPath | Should -BeTrue
        }

        It "Does not remove the folder or call the variable removal functions with -WhatIf & -AndVariables" {
            $WhatIfPath = Join-Path -Path $TestDrive -ChildPath 'WhatIfSettings'
            New-Item -Path $WhatIfPath -ItemType Directory -Force > $null
            Mock Remove-DattoEDRAPIKey -ModuleName $ModuleName { }
            Mock Remove-DattoEDRBaseURI -ModuleName $ModuleName { }

            Remove-DattoEDRModuleSettings -DattoEDRConfigPath $WhatIfPath -AndVariables -WhatIf *> $null

            $WhatIfPath | Should -Exist
            Should -Invoke Remove-DattoEDRAPIKey -ModuleName $ModuleName -Times 0 -Exactly
            Should -Invoke Remove-DattoEDRBaseURI -ModuleName $ModuleName -Times 0 -Exactly
        }

        It "Removes the folder & calls the variable removal functions with -AndVariables" {
            $RemovePath = Join-Path -Path $TestDrive -ChildPath 'RemoveSettings'
            New-Item -Path $RemovePath -ItemType Directory -Force > $null
            Mock Remove-DattoEDRAPIKey -ModuleName $ModuleName { }
            Mock Remove-DattoEDRBaseURI -ModuleName $ModuleName { }

            Remove-DattoEDRModuleSettings -DattoEDRConfigPath $RemovePath -AndVariables | Out-Null

            $RemovePath | Should -Not -Exist
            Should -Invoke Remove-DattoEDRAPIKey -ModuleName $ModuleName -Times 1 -Exactly
            Should -Invoke Remove-DattoEDRBaseURI -ModuleName $ModuleName -Times 1 -Exactly
        }

        It "Removes the configuration folder" {
            New-Item -Path $ExportPath -ItemType Directory -Force > $null
            Remove-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath | Out-Null
            Test-Path -Path $ExportPath | Should -BeFalse
        }

        It "Removes the module variables with -AndVariables" {
            Add-DattoEDRBaseURI -BaseUri 'https://example.DattoEDR.net'
            Add-DattoEDRAPIKey -ApiKey '12345'
            New-Item -Path $ExportPath -ItemType Directory -Force > $null

            Remove-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath -AndVariables | Out-Null

            Get-DattoEDRBaseURI -WarningAction SilentlyContinue | Should -BeNullOrEmpty
            Get-DattoEDRAPIKey -WarningAction SilentlyContinue | Should -BeNullOrEmpty
        }

    }

}

Describe "Testing the module settings round trip using the Windows Data Protection API with [ $PesterTestName ]" -Tag @('moduleSettings') -Skip:(-not $IsWindowsPlatform) {

    BeforeEach {
        Remove-DattoEDRAPIKey -WarningAction SilentlyContinue
        Remove-DattoEDRBaseURI -WarningAction SilentlyContinue
        if (Test-Path -Path $ExportPath) { Remove-Item -Path $ExportPath -Recurse -Force }
    }

    It "Encrypts & restores the API token without mocks" {
        Add-DattoEDRBaseURI -BaseUri 'https://example.DattoEDR.net'
        Add-DattoEDRAPIKey -ApiKey 'dpapi-token'

        Export-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath -WarningAction SilentlyContinue
        Get-Content -Path (Join-Path -Path $ExportPath -ChildPath 'config.psd1') -Raw | Should -Not -Match 'dpapi-token'

        Remove-DattoEDRAPIKey
        Remove-DattoEDRBaseURI
        Import-DattoEDRModuleSettings -DattoEDRConfigPath $ExportPath

        Get-DattoEDRAPIKey -AsPlainText | Should -Be 'dpapi-token'
        Get-DattoEDRBaseURI | Should -Be 'https://example.DattoEDR.net'
    }

}
