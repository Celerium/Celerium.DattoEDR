<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Get-DattoEDRSpec.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the build\Get-DattoEDRSpec.ps1 script

.DESCRIPTION
    Pester tests for the Get-DattoEDRSpec.ps1 script

    No online requests are made, small spec files are used with the -ReferencePath parameter. The tests run
    against a copy of the repository layout in the temp folder so the docs folder of the repository is never changed

.PARAMETER ModuleName
    The name of the local module to import

    Not used by these tests, the parameter exists because every test file receives the same data

.PARAMETER Version
    The version of the local module to import

    Not used by these tests

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Not used by these tests

.LINK
    https://celerium.org

#>

#Requires -Version 5.1
#Requires -Modules @{ ModuleName='Pester'; ModuleVersion='6.0.0' }

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [string]$ModuleName = 'Celerium.DattoEDR',

    [Parameter(Mandatory = $false)]
    [string]$Version,

    [Parameter(Mandatory = $false)]
    [string]$BuildTarget
)

BeforeDiscovery {
    $PesterTestName = (Get-Item -Path $PSCommandPath).Name
}

BeforeAll {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    $BuildPath = Join-Path -Path (Get-TestRootPath) -ChildPath 'build'

    $RepoPath = Join-Path -Path ([System.IO.Path]::GetTempPath()) -ChildPath "Celerium.DattoEDR_GetSpecTest_$([guid]::NewGuid().ToString('N'))"
    New-Item -Path (Join-Path $RepoPath 'build'), (Join-Path $RepoPath 'docs') -ItemType Directory -Force > $null
    Copy-Item -Path (Join-Path $BuildPath 'Get-DattoEDRSpec.ps1'), (Join-Path $BuildPath 'Compare-DattoEDRSpec.ps1') -Destination (Join-Path $RepoPath 'build')

    $GetScript      = Join-Path -Path (Join-Path $RepoPath 'build') -ChildPath 'Get-DattoEDRSpec.ps1'
    $CompareScript  = Join-Path -Path (Join-Path $RepoPath 'build') -ChildPath 'Compare-DattoEDRSpec.ps1'
    $DocsPath       = Join-Path -Path $RepoPath -ChildPath 'docs'

    function New-SpecFile {
        # Creates a small spec file & returns its path
        param ([string]$Name, [string]$SpecVersion = '1.0.0', [string]$Extra = '')

        $Json = '{ "openapi": "3.0.0", "info": { "title": "Pulse API", "version": "' + $SpecVersion + '" }, "paths": { "/api/Agents": { "get": { "summary": "Agents' + $Extra + '" } } } }'
        $Path = Join-Path -Path $RepoPath -ChildPath $Name
        [System.IO.File]::WriteAllText($Path, $Json)
        return $Path
    }

}

AfterAll {
    if ($RepoPath -and (Test-Path -Path $RepoPath)) { Remove-Item -Path $RepoPath -Recurse -Force -ErrorAction SilentlyContinue }
}

Describe "Testing the [ Get-DattoEDRSpec ] script with [ $PesterTestName ]" -Tag @('build') {

    Context "File name" {

        It "Saves the spec as {product}-{version}.json in the docs folder" {
            $Result = & $GetScript -ReferencePath (New-SpecFile -Name 'ref1.json' -SpecVersion '1.0.0')
            $Result.Status | Should -Be 'Created'
            $Result.Path | Should -Be (Join-Path -Path $DocsPath -ChildPath 'DattoEDR-1.0.0.json')
            $Result.Path | Should -Exist
            $Result.Endpoints | Should -Be 1
        }

        It "Uses the version of the spec in the file name" {
            $Result = & $GetScript -ReferencePath (New-SpecFile -Name 'ref2.json' -SpecVersion '2.3.1')
            (Split-Path -Path $Result.Path -Leaf) | Should -Be 'DattoEDR-2.3.1.json'
        }

        It "Uses a custom product name" {
            $Result = & $GetScript -ReferencePath (New-SpecFile -Name 'ref3.json') -Product 'Example'
            (Split-Path -Path $Result.Path -Leaf) | Should -Be 'Example-1.0.0.json'
        }

        It "Replaces characters that are not safe in a file name" {
            $Result = & $GetScript -ReferencePath (New-SpecFile -Name 'ref4.json' -SpecVersion '3.0/beta?') -Product 'Unsafe'
            (Split-Path -Path $Result.Path -Leaf) | Should -Be 'Unsafe-3.0_beta_.json'
        }

    }

    Context "Existing files" {

        It "Does not change a file that is identical" {
            $Reference = New-SpecFile -Name 'ref5.json' -SpecVersion '5.0.0'
            & $GetScript -ReferencePath $Reference > $null
            $Before = (Get-Item -Path (Join-Path $DocsPath 'DattoEDR-5.0.0.json')).LastWriteTimeUtc

            $Result = & $GetScript -ReferencePath $Reference

            $Result.Status | Should -Be 'Unchanged'
            $Result.ArchivePath | Should -BeNullOrEmpty
            (Get-Item -Path $Result.Path).LastWriteTimeUtc | Should -Be $Before
        }

        It "Copies a different file with the same name to the archive before it is replaced" {
            & $GetScript -ReferencePath (New-SpecFile -Name 'ref6a.json' -SpecVersion '6.0.0') > $null
            $Original = (Get-FileHash -Path (Join-Path $DocsPath 'DattoEDR-6.0.0.json')).Hash

            $New    = New-SpecFile -Name 'ref6b.json' -SpecVersion '6.0.0' -Extra ' changed'
            $Result = & $GetScript -ReferencePath $New

            $Result.Status | Should -Be 'Replaced'
            (Get-FileHash -Path $Result.Path).Hash | Should -Be (Get-FileHash -Path $New).Hash
            $Result.ArchivePath | Should -Exist
            (Get-FileHash -Path $Result.ArchivePath).Hash | Should -Be $Original
        }

        It "Does not write anything with -WhatIf" {
            $Reference = New-SpecFile -Name 'ref7.json' -SpecVersion '7.0.0'
            & $GetScript -ReferencePath $Reference -WhatIf > $null
            (Join-Path $DocsPath 'DattoEDR-7.0.0.json') | Should -Not -Exist
        }

    }

    Context "Validation" {

        It "Throws when the reference file does not exist" {
            { & $GetScript -ReferencePath (Join-Path $RepoPath 'missing.json') } | Should -Throw '*not found*'
        }

        It "Throws when the file is not JSON" {
            $Path = Join-Path -Path $RepoPath -ChildPath 'bad.json'
            [System.IO.File]::WriteAllText($Path, '<html>not json</html>')
            { & $GetScript -ReferencePath $Path } | Should -Throw '*not valid JSON*'
        }

        It "Throws when the file is not an OpenAPI spec" {
            $Path = Join-Path -Path $RepoPath -ChildPath 'notspec.json'
            [System.IO.File]::WriteAllText($Path, '{ "hello": "world" }')
            { & $GetScript -ReferencePath $Path } | Should -Throw '*not an OpenAPI spec*'
        }

        It "Throws when the spec does not have a version" {
            $Path = Join-Path -Path $RepoPath -ChildPath 'noversion.json'
            [System.IO.File]::WriteAllText($Path, '{ "openapi": "3.0.0", "info": { "title": "x" }, "paths": { "/a": { "get": {} } } }')
            { & $GetScript -ReferencePath $Path } | Should -Throw '*info.version*'
        }

        It "Throws when the spec does not have paths" {
            $Path = Join-Path -Path $RepoPath -ChildPath 'nopaths.json'
            [System.IO.File]::WriteAllText($Path, '{ "openapi": "3.0.0", "info": { "title": "x", "version": "1.0.0" }, "paths": {} }')
            { & $GetScript -ReferencePath $Path } | Should -Throw '*any paths*'
        }

    }

    Context "Online spec url" {

        BeforeAll {
            $SavedEnvironment = Save-TestEnvironment
            $SavedBaseUri     = Get-Variable -Name 'DattoEDRModuleBaseUri' -Scope Global -ValueOnly -ErrorAction SilentlyContinue
        }

        BeforeEach {
            Clear-TestEnvironment
            Remove-Variable -Name 'DattoEDRModuleBaseUri' -Scope Global -Force -ErrorAction SilentlyContinue
            # Nothing is downloaded, the mocked download returns the url that was requested in the error message
            Mock -CommandName Invoke-WebRequest -MockWith { throw "mocked download of $Uri" }
        }

        AfterAll {
            Restore-TestEnvironment -Saved $SavedEnvironment
            if ($SavedBaseUri) { Set-Variable -Name 'DattoEDRModuleBaseUri' -Value $SavedBaseUri -Option ReadOnly -Scope Global -Force }
            else { Remove-Variable -Name 'DattoEDRModuleBaseUri' -Scope Global -Force -ErrorAction SilentlyContinue }
        }

        It "Throws when no console is defined (there is no default console)" {
            { & $GetScript } | Should -Throw '*DATTOEDR_BASE_URI*'
            Should -Invoke -CommandName Invoke-WebRequest -Times 0 -Exactly
        }

        It "Uses the DATTOEDR_BASE_URI environment variable" {
            $env:DATTOEDR_BASE_URI = 'https://example.infocyte.com/api/Agents'
            { & $GetScript } | Should -Throw '*https://example.infocyte.com/explorer/openapi.json*'
        }

        It "Uses the older DattoEDR_BASE_URI environment variable" {
            [Environment]::SetEnvironmentVariable('DattoEDR_BASE_URI', 'https://legacy.infocyte.com')
            { & $GetScript } | Should -Throw '*https://legacy.infocyte.com/explorer/openapi.json*'
        }

        It "Uses the base uri of the current session" {
            Set-Variable -Name 'DattoEDRModuleBaseUri' -Value 'https://session.infocyte.com' -Scope Global -Force
            { & $GetScript } | Should -Throw '*https://session.infocyte.com/explorer/openapi.json*'
        }

        It "Uses the -Uri parameter" {
            { & $GetScript -Uri 'https://custom.example.org/openapi.json' } | Should -Throw '*https://custom.example.org/openapi.json*'
        }

    }

    Context "Newest spec" {

        It "Is used by Compare-DattoEDRSpec.ps1 when more than one spec is in the docs folder" {
            # The docs folder now has DattoEDR-1.0.0, 2.3.1, 5.0.0, & 6.0.0 files, 6.0.0 is the newest
            $Result = & $CompareScript -ReferencePath (Join-Path $DocsPath 'DattoEDR-6.0.0.json')
            (Split-Path -Path $Result.LocalPath -Leaf) | Should -Be 'DattoEDR-6.0.0.json'
            $Result.Identical | Should -BeTrue
        }

    }

}
