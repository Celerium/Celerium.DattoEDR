<#
.NOTES
    Copyright 1990-2025 Celerium

    NAME: Add-DattoEDRAPIKey.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the Add-DattoEDRAPIKey, Get-DattoEDRAPIKey, & Remove-DattoEDRAPIKey functions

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
}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

BeforeDiscovery {
    $PesterTestName = (Get-Item -Path $PSCommandPath).Name
    $CommandName = $PesterTestName -replace '.Tests.ps1',''
}

Describe "Testing the API key functions with [ $PesterTestName ]" -Tag @('apiKeys') {

    BeforeEach {
        Remove-DattoEDRAPIKey -WarningAction SilentlyContinue
    }

    Context "[ Add-DattoEDRAPIKey ] testing function" {

        It "Should have an alias of [ Set-DattoEDRAPIKey ]" {
            Get-Alias -Name Set-DattoEDRAPIKey | Should -Not -BeNullOrEmpty
        }

        It "Stores the key as a SecureString" {
            Add-DattoEDRAPIKey -ApiKey 'abc123'
            Get-DattoEDRAPIKey | Should -BeOfType [System.Security.SecureString]
        }

        It "Should accept a value from the pipeline" {
            'abc123' | Add-DattoEDRAPIKey
            Get-DattoEDRAPIKey -AsPlainText | Should -Be 'abc123'
        }

        It "Should accept a SecureString" {
            $Secure = ConvertTo-SecureString 'secure123' -AsPlainText -Force
            Add-DattoEDRAPIKey -ApiKeySecureString $Secure
            Get-DattoEDRAPIKey -AsPlainText | Should -Be 'secure123'
        }

        It "Prompts for the key when none is provided" {
            Mock Read-Host -ModuleName $ModuleName { ConvertTo-SecureString 'prompted' -AsPlainText -Force }
            Add-DattoEDRAPIKey
            Get-DattoEDRAPIKey -AsPlainText | Should -Be 'prompted'
        }

        It "Replaces an existing key" {
            Add-DattoEDRAPIKey -ApiKey 'first'
            Add-DattoEDRAPIKey -ApiKey 'second'
            Get-DattoEDRAPIKey -AsPlainText | Should -Be 'second'
        }

    }

    Context "[ Get-DattoEDRAPIKey ] testing function" {

        It "Warns when no key is set" {
            Get-DattoEDRAPIKey -WarningVariable keyWarning -WarningAction SilentlyContinue | Should -BeNullOrEmpty
            $KeyWarning | Should -Not -BeNullOrEmpty
        }

        It "Returns a SecureString by default" {
            Add-DattoEDRAPIKey -ApiKey 'abc123'
            Get-DattoEDRAPIKey | Should -BeOfType [System.Security.SecureString]
        }

        It "Returns plain text with -AsPlainText" {
            Add-DattoEDRAPIKey -ApiKey 'abc123'
            Get-DattoEDRAPIKey -AsPlainText | Should -BeExactly 'abc123'
        }

    }

    Context "[ Remove-DattoEDRAPIKey ] testing function" {

        It "Removes the key" {
            Add-DattoEDRAPIKey -ApiKey 'abc123'
            Remove-DattoEDRAPIKey
            Get-DattoEDRAPIKey -WarningAction SilentlyContinue | Should -BeNullOrEmpty
        }

        It "Warns when there is nothing to remove" {
            Remove-DattoEDRAPIKey -WarningVariable removeWarning -WarningAction SilentlyContinue
            $RemoveWarning | Should -Not -BeNullOrEmpty
        }

        It "Honors -WhatIf" {
            Add-DattoEDRAPIKey -ApiKey 'abc123'
            Remove-DattoEDRAPIKey -WhatIf
            Get-DattoEDRAPIKey -AsPlainText | Should -Be 'abc123'
        }

    }

}
