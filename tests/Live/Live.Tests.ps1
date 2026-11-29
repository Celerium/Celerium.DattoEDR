<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Live.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Optional read-only integration tests against a real DattoEDR console

.DESCRIPTION
    Pester tests that make real GET requests against a DattoEDR console

    These tests are tagged with 'Live' and are excluded by default. They are skipped unless
    all of the following environment variables are set:

        DATTOEDR_BASE_URI    The console url, such as https://example.infocyte.com
        DATTOEDR_API_KEY     A DattoEDR API token (personal access token)

    The older mixed case DattoEDR_BASE_URI & DattoEDR_API_KEY names are also accepted

    Every request is a read-only GET request, no write function is ever called

.PARAMETER ModuleName
    The name of the local module to import

.PARAMETER Version
    The version of the local module to import

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Allowed values:
        'built', 'notBuilt'

.EXAMPLE
    .\build\Invoke-PesterTests.ps1 -Version 1.0.0 -IncludeTag Live -ExcludeTag Online

    Runs only the live tests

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

BeforeDiscovery {
    $PesterTestName    = (Get-Item -Path $PSCommandPath).Name
    $LiveConfigured     = [bool](($env:DATTOEDR_BASE_URI -or $env:DattoEDR_BASE_URI) -and ($env:DATTOEDR_API_KEY -or $env:DattoEDR_API_KEY))
}

BeforeAll {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    if (Get-TestLiveConfiguration) {

        Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget -KeepEnvironment

        $AgentCount = (Get-DattoEDRAgentsCount).count

    }

}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

Describe "Testing the live read-only functions of [ $ModuleName ] with [ $PesterTestName ]" -Tag @('Live') -Skip:(-not $LiveConfigured) {

    BeforeEach {
        # The requests are spaced out to stay far below the rate limit of the console
        Start-Sleep -Milliseconds 500
    }

    Context "Authentication" {

        It "The API token is valid" {
            (Test-DattoEDRAPIKey).StatusCode | Should -Be 200
        }

        It "Rejects an invalid API token" {
            $Current = Get-DattoEDRAPIKey -AsPlainText
            try {
                Add-DattoEDRAPIKey -ApiKey 'invalid-token-for-testing'
                (Test-DattoEDRAPIKey).StatusCode | Should -Be 401
            }
            finally { Add-DattoEDRAPIKey -ApiKey $Current }
        }

    }

    Context "Read requests" {

        It "Counts the agents" {
            $AgentCount | Should -BeGreaterOrEqual 0
        }

        It "Returns the first agents with a filter" {
            $Agents = @(Get-DattoEDRAgents -Filter @{ limit = 2 })
            $Agents.Count | Should -BeLessOrEqual 2
        }

        It "Returns every agent with -AllResults" {
            if ($AgentCount -gt 5000) { Set-ItResult -Skipped -Because 'there are too many agents to page through in a test'; return }

            # The page size keeps the number of requests small (about 3 pages) while still testing the paging
            $PageSize = [Math]::Max(1, [int][Math]::Ceiling($AgentCount / 3))
            $Agents = @(Get-DattoEDRAgents -Filter @{ limit = $PageSize } -AllResults)
            $Agents.Count | Should -Be $AgentCount
            ($Agents.id | Select-Object -Unique).Count | Should -Be $AgentCount -Because 'paging should not return duplicates'
        }

        It "Gets a single agent by id" {
            $Agent = @(Get-DattoEDRAgents -Filter @{ limit = 1 }) | Select-Object -First 1
            if (-not $Agent) { Set-ItResult -Skipped -Because 'there are no agents'; return }

            (Get-DattoEDRAgents -Id $Agent.id).id | Should -Be $Agent.id
        }

        It "Gets the organizations & locations" {
            { Get-DattoEDROrganizations -Filter @{ limit = 5 } } | Should -Not -Throw
            { Get-DattoEDRLocations -Filter @{ limit = 5 } } | Should -Not -Throw
        }

        It "Gets the alerts" {
            { Get-DattoEDRAlerts -Filter @{ limit = 5 } } | Should -Not -Throw
            (Get-DattoEDRAlertsCount).count | Should -BeGreaterOrEqual 0
        }

    }

}
