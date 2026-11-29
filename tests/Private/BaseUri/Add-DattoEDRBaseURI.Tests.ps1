<#
.NOTES
    Copyright 1990-2025 Celerium

    NAME: Add-DattoEDRBaseURI.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the Add-DattoEDRBaseURI, Get-DattoEDRBaseURI, & Remove-DattoEDRBaseURI functions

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

Describe "Testing the base uri functions with [ $PesterTestName ]" -Tag @('baseUri') {

    BeforeEach {
        Remove-DattoEDRBaseURI -WarningAction SilentlyContinue
    }

    Context "[ Add-DattoEDRBaseURI ] testing function" {

        It "Should have an alias of [ Set-DattoEDRBaseURI ]" {
            Get-Alias -Name Set-DattoEDRBaseURI | Should -Not -BeNullOrEmpty
        }

        It "Sets the base uri" {
            Add-DattoEDRBaseURI -BaseURI 'https://example.DattoEDR.net'
            Get-DattoEDRBaseURI | Should -Be 'https://example.DattoEDR.net'
        }

        It "Should accept a value from the pipeline" {
            'https://example.DattoEDR.net' | Add-DattoEDRBaseURI
            Get-DattoEDRBaseURI | Should -Be 'https://example.DattoEDR.net'
        }

        It "Removes a trailing slash" {
            Add-DattoEDRBaseURI -BaseURI 'https://example.DattoEDR.net/'
            Get-DattoEDRBaseURI | Should -Be 'https://example.DattoEDR.net'
        }

        It "Only keeps the scheme & host" {
            Add-DattoEDRBaseURI -BaseURI 'https://example.DattoEDR.net/api/Agents?limit=1'
            Get-DattoEDRBaseURI | Should -Be 'https://example.DattoEDR.net'
        }

        It "Rejects an invalid uri <_>" -ForEach 'http://example.DattoEDR.net', 'example.DattoEDR.net', 'ftp://example.DattoEDR.net', 'not a uri' {
            { Add-DattoEDRBaseURI -BaseURI $_ } | Should -Throw '*not valid*'
            Get-DattoEDRBaseURI -WarningAction SilentlyContinue | Should -BeNullOrEmpty
        }

    }

    Context "[ Get-DattoEDRBaseURI ] testing function" {

        It "Warns when the base uri is not set" {
            Get-DattoEDRBaseURI -WarningVariable uriWarning -WarningAction SilentlyContinue | Should -BeNullOrEmpty
            $UriWarning | Should -Not -BeNullOrEmpty
        }

        It "Returns the complete api uri with -AndApiUri" {
            Add-DattoEDRBaseURI -BaseURI 'https://example.DattoEDR.net'
            Get-DattoEDRBaseURI -AndApiUri | Should -Be 'https://example.DattoEDR.net/api'
        }

    }

    Context "[ Remove-DattoEDRBaseURI ] testing function" {

        It "Removes the base uri" {
            Add-DattoEDRBaseURI -BaseURI 'https://example.DattoEDR.net'
            Remove-DattoEDRBaseURI
            Get-DattoEDRBaseURI -WarningAction SilentlyContinue | Should -BeNullOrEmpty
        }

        It "Warns when there is nothing to remove" {
            Remove-DattoEDRBaseURI -WarningVariable removeWarning -WarningAction SilentlyContinue
            $RemoveWarning | Should -Not -BeNullOrEmpty
        }

        It "Honors -WhatIf" {
            Add-DattoEDRBaseURI -BaseURI 'https://example.DattoEDR.net'
            Remove-DattoEDRBaseURI -WhatIf
            Get-DattoEDRBaseURI | Should -Be 'https://example.DattoEDR.net'
        }

    }

}
