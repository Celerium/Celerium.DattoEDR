<#
.NOTES
    Copyright 1990-2025 Celerium

    NAME: PublicFunctions.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for every generated public function

.DESCRIPTION
    Pester tests that verify every endpoint in the endpoints.csv file has a public function
    and that each function calls the expected endpoint with the expected method

    Invoke-DattoEDRRequest is mocked in every test, & Invoke-WebRequest is mocked to throw, so
    no real API calls are ever made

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

BeforeDiscovery {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    $PesterTestName    = (Get-Item -Path $PSCommandPath).Name

    $EndpointData       = Get-TestEndpointData
    $Implemented        = $EndpointData.Implemented

}

BeforeAll {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget

    Mock Invoke-DattoEDRRequest -ModuleName $ModuleName { }
    Mock Invoke-WebRequest -ModuleName $ModuleName { throw 'Unexpected un-mocked request' }

    $ModulePath         = Get-TestModulePath -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget
    $EndpointData       = Get-TestEndpointData

}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

Describe "Testing the [ $BuildTarget ] public functions of [ $ModuleName ] with [ $PesterTestName ]" -Tag @('public') {

    Context "[ endpoints.csv ] tracking" {

        It "Has a function for every endpoint except the HEAD endpoints" {
            $EndpointData.NotImplemented.Count | Should -Be 0
            $EndpointData.Implemented.Count | Should -BeGreaterThan 1600
        }

        It "Tracks the HEAD endpoints without a function" {
            $EndpointData.Head.Count | Should -BeGreaterThan 0
            foreach ($Row in $EndpointData.Head) { $Row.Function | Should -BeNullOrEmpty }
        }

        It "Tracks every HTTP method" {
            $EndpointData.Implemented.httpMethod | Select-Object -Unique | Should -Contain 'GET'
            $EndpointData.Implemented.httpMethod | Select-Object -Unique | Should -Contain 'POST'
            $EndpointData.Implemented.httpMethod | Select-Object -Unique | Should -Contain 'PUT'
            $EndpointData.Implemented.httpMethod | Select-Object -Unique | Should -Contain 'PATCH'
            $EndpointData.Implemented.httpMethod | Select-Object -Unique | Should -Contain 'DELETE'
        }

        It "Combines a list endpoint & its single item endpoint into one function" {
            $Combined = $EndpointData.Implemented | Group-Object { $_.functionName } | Where-Object { $_.Count -gt 1 }
            $Combined.Count | Should -BeGreaterThan 100
            $Combined.Name | Should -Contain 'Get-DattoEDRAgents'
        }

        It "Exports a function for every tracked function" {
            $Exported = (Get-Module -Name $ModuleName).ExportedFunctions.Keys
            foreach ($Function in ($EndpointData.Implemented.functionName | Select-Object -Unique)) { $Exported | Should -Contain $Function }
        }

        It "Tracks every other exported function as Internal" {
            $Tracked = $EndpointData.Implemented.functionName
            $Other = (Get-Module -Name $ModuleName).ExportedFunctions.Keys | Where-Object { $_ -notin $Tracked }
            foreach ($Function in $Other) { $EndpointData.Internal.Function | Should -Contain $Function }
        }

        It "Marks the write endpoints" {
            @($EndpointData.Implemented | Where-Object { $_.isWrite }).Count | Should -BeGreaterThan 900
        }

        It "Treats the GET endpoints that change data as write functions" {
            $Row = $EndpointData.Rows | Where-Object { $_.EndpointUri -like '*/refreshAccessToken' }
            $Row.Method | Should -Be 'GET'
            $Row.Function | Should -BeLike 'Get-*'
            $Row.Notes | Should -BeLike '*Write*'
        }

        It "Uses Get- for GET, New- for POST, Set- for PUT\PATCH, & Remove- for DELETE" {
            $Bad = $EndpointData.Rows | Where-Object { $_.Category -ne 'Internal' -and $_.Function -and -not (
                ($_.Method -eq 'GET' -and $_.Function -like 'Get-*') -or
                ($_.Method -eq 'POST' -and $_.Function -like 'New-*') -or
                ($_.Method -in 'PUT', 'PATCH' -and $_.Function -like 'Set-*') -or
                ($_.Method -eq 'DELETE' -and $_.Function -like 'Remove-*')
            ) }
            $Bad | Should -BeNullOrEmpty
        }

        It "Tracks every endpoint of the spec" {
            $SpecPath = Get-TestSpecPath
            if (-not $SpecPath) { Set-ItResult -Skipped -Because 'the spec was not found in the docs folder'; return }

            $Spec     = Get-Content -Path $SpecPath -Raw | ConvertFrom-Json
            $Expected = foreach ($Path in $Spec.paths.PSObject.Properties) { foreach ($Method in $Path.Value.PSObject.Properties.Name) { if ($Method -in 'get', 'post', 'put', 'patch', 'delete', 'head') { 1 } } }
            @($Expected).Count | Should -Be @($EndpointData.Rows | Where-Object { $_.Category -ne 'Internal' }).Count
        }

    }

    Context "[ <functionName> ] <httpMethod> <endpointUri>" -ForEach $Implemented {

        It "[ <functionName> ] is exported by the module" {
            Get-Command -Name $FunctionName -Module $ModuleName -ErrorAction SilentlyContinue | Should -Not -BeNullOrEmpty
        }

        It "[ <functionName> ] calls the endpoint with the expected request" {
            $Command    = Get-Command -Name $FunctionName -Module $ModuleName
            $Parameters = Get-TestParameterSet -Command $Command -ParameterSetName $ParameterSet
            if ($IsWrite) { $Parameters.Confirm = $false }

            & $FunctionName @Parameters > $null

            if ($IsWrite) {
                Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                    $Method -eq $HttpMethod -and $ResourceURI -match $PathPattern -and $ResourceURI -notmatch '[{}]'
                }
            }
            else {
                Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                    $Method -eq 'GET' -and $ResourceURI -match $PathPattern -and $ResourceURI -notmatch '[{}]' -and -not $Destructive
                }
            }
        }

        It "[ <functionName> ] sends every query parameter" {
            $Command    = Get-Command -Name $FunctionName -Module $ModuleName
            $Parameters = Get-TestParameterSet -Command $Command -ParameterSetName $ParameterSet -All
            if ($IsWrite) { $Parameters.Confirm = $false }

            # Path, header, & body parameters are excluded from the query string by the function
            $Excluded = @([regex]::Matches($Command.Definition, "-Exclude ((?:'[^']+'(?:, )?)+)") | ForEach-Object { [regex]::Matches($_.Groups[1].Value, "'([^']+)'") | ForEach-Object { $_.Groups[1].Value } } | Select-Object -Unique)
            $Expected = @($Parameters.Keys | Where-Object { $_ -notin $Excluded -and $_ -ne 'Confirm' }).Count

            & $FunctionName @Parameters > $null

            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $UriFilter.Count -eq $Expected }
        }

        It "[ <functionName> ] does not send anything with -WhatIf" -Skip:(-not $IsWrite) {
            $Command    = Get-Command -Name $FunctionName -Module $ModuleName
            $Parameters = Get-TestParameterSet -Command $Command -ParameterSetName $ParameterSet

            & $FunctionName @Parameters -WhatIf > $null

            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 0 -Exactly
        }

    }

    Context "[ $ModuleName ] behavior" {

        It "Passes -AllResults to the request" {
            Get-DattoEDRAgents -AllResults > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $AllResults -eq $true }
        }

        It "Only has -AllResults on functions that return a list" {
            (Get-Command -Name Get-DattoEDRAgents).Parameters.Keys | Should -Contain 'AllResults'
            (Get-Command -Name Get-DattoEDRAgentsCount).Parameters.Keys | Should -Not -Contain 'AllResults'
        }

        It "Does not have a -Raw parameter" {
            (Get-Command -Name Get-DattoEDRAgents).Parameters.Keys | Should -Not -Contain 'Raw'
        }

        It "Sends the filter to the request" {
            Get-DattoEDRAgents -Filter @{ limit = 5 } > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $UriFilter['filter'].limit -eq 5 }
        }

        It "Sends the where of a count function to the request" {
            Get-DattoEDRAgentsCount -Where '{"active":true}' > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $ResourceURI -eq '/api/Agents/count' -and $UriFilter['where'] -eq '{"active":true}' }
        }

        It "Lists with a combined function when no id is used" {
            Get-DattoEDRAgents > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $ResourceURI -eq '/api/Agents' }
        }

        It "Gets a single item with a combined function when the id is used" {
            Get-DattoEDRAgents -Id '123' > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $ResourceURI -eq '/api/Agents/123' }
        }

        It "Keeps the original single item function names as aliases" {
            (Get-Alias -Name Get-DattoEDRAgentsById).ResolvedCommandName | Should -Be 'Get-DattoEDRAgents'
            Get-DattoEDRAgentsById -Id '123' > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $ResourceURI -eq '/api/Agents/123' }
        }

        It "Combines nested single item endpoints" {
            Get-DattoEDRUsersRoleMappings -Id '1' -Fk '2' > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $ResourceURI -eq '/api/users/1/roleMappings/2' }
        }

        It "Does not allow the list & single item parameters to be mixed" {
            { Get-DattoEDRAgents -Id '123' -AllResults } | Should -Throw
        }

        It "Escapes path parameters" {
            Get-DattoEDRAgents -Id 'a/b c' > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $ResourceURI -eq '/api/Agents/a%2Fb%20c' }
        }

        It "Accepts the path parameter from the pipeline by property name" {
            [PSCustomObject]@{ id = '123' } | Get-DattoEDRAlerts > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $ResourceURI -eq '/api/Alerts/123' }
        }

        It "Marks a GET function that changes data as destructive" {
            Get-DattoEDRUsersRefreshAccessToken -Id '1' -Confirm:$false > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Method -eq 'GET' -and $Destructive -eq $true }
        }

        It "Asks for confirmation before a GET function that changes data sends a request" {
            Get-DattoEDRUsersRefreshAccessToken -Id '1' -WhatIf > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 0 -Exactly
        }

        It "Sets the parameter debug variable when a write function is called with -WhatIf" {
            Remove-Variable -Name 'New_DattoEDRFlags_Parameters' -Scope Global -Force -ErrorAction SilentlyContinue
            New-DattoEDRFlags -Data @{ name = 'example' } -WhatIf > $null
            $Debug = Get-Variable -Name 'New_DattoEDRFlags_Parameters' -Scope Global -ValueOnly -ErrorAction SilentlyContinue
            $Debug | Should -Not -BeNullOrEmpty
            $Debug.Method | Should -Be 'POST'
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 0 -Exactly
        }

        It "Sends a POST body with a New- function" {
            New-DattoEDRFlags -Data @{ name = 'example' } -Confirm:$false > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                $Method -eq 'POST' -and $ResourceURI -eq '/api/Flags' -and $Data.name -eq 'example'
            }
        }

        It "Sends a PATCH & a PUT with a Set- function" {
            Set-DattoEDRFlagsPatch -Id '1' -Data @{ name = 'example' } -Confirm:$false > $null
            Set-DattoEDRFlagsPut -Id '1' -Data @{ name = 'example' } -Confirm:$false > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Method -eq 'PATCH' -and $ResourceURI -eq '/api/Flags/1' }
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Method -eq 'PUT' -and $ResourceURI -eq '/api/Flags/1' }
        }

        It "Sends a DELETE with a Remove- function" {
            Remove-DattoEDRFlagsById -Id '1' -Confirm:$false > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Method -eq 'DELETE' -and $ResourceURI -eq '/api/Flags/1' }
        }

        It "Requires a body for a write function that has one" {
            { New-DattoEDRFlags -Confirm:$false -ErrorAction Stop } | Should -Throw
        }

        It "Uses the plain path of the endpoints that use a regular expression in the spec" {
            Get-DattoEDRExtensionGlobalVariables > $null
            Should -Invoke Invoke-DattoEDRRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $ResourceURI -eq '/api/ExtensionGlobalVariables' }
        }

    }

    Context "[ $ModuleName ] write function wiring" {

        BeforeAll {
            $WriteNames     = @($EndpointData.Implemented | Where-Object { $_.isWrite } | ForEach-Object { $_.functionName } | Select-Object -Unique)
            $ReadNames      = @($EndpointData.Implemented | Where-Object { -not $_.isWrite } | ForEach-Object { $_.functionName } | Select-Object -Unique)
        }

        It "Every write function asks for confirmation (SupportsShouldProcess & ConfirmImpact High)" {
            $Bad = foreach ($Name in $WriteNames) {
                $Binding = (Get-Command -Name $Name -Module $ModuleName).ScriptBlock.Attributes | Where-Object { $_ -is [System.Management.Automation.CmdletBindingAttribute] }
                if (-not $Binding.SupportsShouldProcess -or $Binding.ConfirmImpact -ne 'High') { $Name }
            }
            $Bad | Should -BeNullOrEmpty
        }

        It "Every write function uses ShouldProcess before it sends a request" {
            $Bad = foreach ($Name in $WriteNames) {
                $Definition = (Get-Command -Name $Name -Module $ModuleName).Definition
                $Should = $Definition.IndexOf('$PSCmdlet.ShouldProcess(')
                $Send   = $Definition.IndexOf('Invoke-DattoEDRRequest @InvokeParams')
                if ($Should -lt 0 -or $Send -lt $Should) { $Name }
            }
            $Bad | Should -BeNullOrEmpty
        }

        It "Every read function only sends GET requests" {
            $Bad = foreach ($Name in $ReadNames) {
                $Definition = (Get-Command -Name $Name -Module $ModuleName).Definition
                if ($Definition -notmatch "Method\s*=\s*'GET'" -or $Definition -match "Destructive|ShouldProcess") { $Name }
            }
            $Bad | Should -BeNullOrEmpty
        }

        It "Every alias points to an exported function" {
            $Aliases = (Get-Module -Name $ModuleName).ExportedAliases
            foreach ($Name in $Aliases.Keys) { (Get-Module -Name $ModuleName).ExportedFunctions.Keys | Should -Contain $Aliases[$Name].ReferencedCommand.Name }
        }

    }

}

Describe "Testing that nothing in the repository sends a write request automatically with [ $PesterTestName ]" -Tag @('public', 'writeSafety') {

    BeforeAll {

        $WriteFunctions = @($EndpointData.Implemented | Where-Object { $_.isWrite } | ForEach-Object { $_.functionName } | Select-Object -Unique)

        $RootPath   = Get-TestRootPath
        $Scripts    = @(Get-ChildItem -Path (Join-Path -Path $RootPath -ChildPath 'examples') -Filter '*.ps1' -File) + @(Get-ChildItem -Path (Join-Path -Path $RootPath -ChildPath 'tests\Live') -Filter '*.ps1' -File)

        $ModuleFiles = @(Get-ChildItem -Path $ModulePath -Include '*.ps1', '*.psm1' -Recurse)

    }

    It "The example scripts & the live tests do not call a write function" {
        $Scripts.Count | Should -BeGreaterThan 2
        $Calls = foreach ($Script in $Scripts) {
            $Ast = [System.Management.Automation.Language.Parser]::ParseFile($Script.FullName, [ref]$null, [ref]$null)
            $Ast.FindAll({ param($Node) $Node -is [System.Management.Automation.Language.CommandAst] }, $true) | ForEach-Object { $_.GetCommandName() } | Where-Object { $_ -in $WriteFunctions }
        }
        $Calls | Should -BeNullOrEmpty
    }

    It "Only the request & test functions call the web cmdlets" {
        $Callers = foreach ($File in $ModuleFiles) {
            $Ast = [System.Management.Automation.Language.Parser]::ParseFile($File.FullName, [ref]$null, [ref]$null)
            $Calls = $Ast.FindAll({ param($Node) $Node -is [System.Management.Automation.Language.CommandAst] -and $Node.GetCommandName() -in 'Invoke-WebRequest', 'Invoke-RestMethod', 'Invoke-Expression', 'iex' }, $true)
            if ($Calls) { $File.Name }
        }

        if ($BuildTarget -eq 'built') { $Callers | Should -Be "$ModuleName.psm1" }
        else { $Callers | Sort-Object | Should -Be @('Invoke-DattoEDRRequest.ps1', 'Test-DattoEDRAPIKey.ps1') }
    }

    It "The only function that sends a request that is not a GET request is Invoke-DattoEDRRequest" {
        $Hits = foreach ($File in $ModuleFiles) {
            $Ast = [System.Management.Automation.Language.Parser]::ParseFile($File.FullName, [ref]$null, [ref]$null)
            $Hashtables = $Ast.FindAll({ param($Node) $Node -is [System.Management.Automation.Language.HashtableAst] }, $true)
            foreach ($Hashtable in $Hashtables) {
                foreach ($Pair in $Hashtable.KeyValuePairs) {
                    if ($Pair.Item1.Extent.Text.Trim('"', "'") -eq 'Method') {
                        $Value = $Pair.Item2.Extent.Text.Trim().Trim('"', "'")
                        if ($Value -notin 'GET', 'POST', 'PUT', 'PATCH', 'DELETE', '$Method') { "$($File.Name)=$Value" }
                    }
                }
            }
        }
        $Hits | Should -BeNullOrEmpty
    }

}
