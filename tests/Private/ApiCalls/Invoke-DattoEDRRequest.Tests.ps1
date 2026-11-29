<#
.NOTES
    Copyright 1990-2025 Celerium

    NAME: Invoke-DattoEDRRequest.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the Invoke-DattoEDRRequest function

.DESCRIPTION
    Pester tests for the Invoke-DattoEDRRequest function

    No real API calls are made, Invoke-WebRequest is mocked in every test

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
    Add-FakeHttpException

    Add-DattoEDRBaseURI -BaseURI 'https://example.DattoEDR.net'
    Add-DattoEDRAPIKey -ApiKey 'test-token'

    Mock Start-Sleep -ModuleName $ModuleName {}

    # Safety net so that a test without its own mock can never make a real request
    Mock Invoke-WebRequest -ModuleName $ModuleName { throw 'Unexpected un-mocked request' }
}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

BeforeDiscovery {
    $PesterTestName = (Get-Item -Path $PSCommandPath).Name
    $CommandName = $PesterTestName -replace '.Tests.ps1',''
}

Describe "Testing [ $CommandName ] function with [ $PesterTestName ]" -Tag @('apiCalls') {

    Context "[ $CommandName ] write requests" {

        BeforeEach {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"count":1}'))
                }
            }
        }

        It "Exposes every method" {
            $Attribute = (Get-Command Invoke-DattoEDRRequest).Parameters['Method'].Attributes | Where-Object { $_ -is [System.Management.Automation.ValidateSetAttribute] }
            $Attribute.ValidValues | Should -Be @('GET', 'POST', 'PUT', 'PATCH', 'DELETE')
        }

        It "Sends the [ <_> ] method with the body & query string" -ForEach 'POST', 'PUT', 'PATCH', 'DELETE' {
            Invoke-DattoEDRRequest -Method $_ -ResourceURI '/api/Flags' -UriFilter @{ where = @{ id = '1' } } -Data @{ a = 1 } > $null

            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                $Method -eq $_ -and $Uri.AbsoluteUri -eq 'https://example.DattoEDR.net/api/Flags?where=%7B%22id%22%3A%221%22%7D' -and $Body -eq '{"a":1}' -and $ContentType -like 'application/json*'
            }
        }

        It "Sends a JSON string body as is" {
            Invoke-DattoEDRRequest -Method PUT -ResourceURI '/api/Flags' -Data '{"x":[1,2]}' > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Body -eq '{"x":[1,2]}' }
        }

        It "Never retries a write request" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $Ex = [FakeHttpException]::new('unavailable')
                $Ex.Response = [PSCustomObject]@{ StatusCode = 503; Headers = @{} }
                throw $Ex
            }
            { Invoke-DattoEDRRequest -Method POST -ResourceURI '/api/Flags' -WarningAction SilentlyContinue } | Should -Throw '*503*'
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
            Should -Invoke Start-Sleep -ModuleName $ModuleName -Times 0 -Exactly
        }

        It "Never retries a GET request that is marked as destructive" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $Ex = [FakeHttpException]::new('unavailable')
                $Ex.Response = [PSCustomObject]@{ StatusCode = 503; Headers = @{} }
                throw $Ex
            }
            { Invoke-DattoEDRRequest -Method GET -ResourceURI '/api/users/1/refreshAccessToken' -Destructive -WarningAction SilentlyContinue } | Should -Throw '*503*'
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
        }

        It "Ignores -AllResults for a write request" {
            Invoke-DattoEDRRequest -Method POST -ResourceURI '/api/Flags' -AllResults > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
        }

    }

    Context "[ $CommandName ] request building" {

        BeforeEach {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('[{"id":"1"},{"id":"2"}]'))
                }
            }
        }

        It "Throws when the base uri or API token are not set" {
            Remove-DattoEDRAPIKey -WarningAction SilentlyContinue
            { Invoke-DattoEDRRequest -ResourceURI '/api/Agents' } | Should -Throw '*Add-DattoEDRAPIKey*'
            Add-DattoEDRAPIKey -ApiKey 'test-token'
        }

        It "Sends a GET request with the raw API token & query string" {
            Invoke-DattoEDRRequest -ResourceURI '/api/Agents' -UriFilter @{ filter = '{"limit":5}'; refresh = $true } > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                $Method -eq 'GET' -and
                $Uri -eq 'https://example.DattoEDR.net/api/Agents?filter=%7B%22limit%22%3A5%7D&refresh=true' -and
                $Headers['Authorization'] -eq 'test-token'
            }
        }

        It "Sends a hashtable filter as compressed JSON" {
            Invoke-DattoEDRRequest -ResourceURI '/api/Agents' -UriFilter @{ filter = @{ limit = 5 } } > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                $Uri -eq 'https://example.DattoEDR.net/api/Agents?filter=%7B%22limit%22%3A5%7D'
            }
        }

        It "Adds a missing leading slash to the resource uri" {
            Invoke-DattoEDRRequest -ResourceURI 'api/Agents' > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Uri -eq 'https://example.DattoEDR.net/api/Agents' }
        }

        It "Sends additional headers but never overwrites the Authorization header" {
            Invoke-DattoEDRRequest -ResourceURI '/x' -Headers @{ 'X-Custom' = 'yes'; 'Authorization' = 'bad' } > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                $Headers['X-Custom'] -eq 'yes' -and $Headers['Authorization'] -eq 'test-token'
            }
        }

        It "Sends the data parameter as a JSON body" {
            Invoke-DattoEDRRequest -ResourceURI '/x' -Data @('a', 'b') > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Body -eq '["a","b"]' -and $Method -eq 'GET' }
        }

        It "Does not store the API token in the debug variable" {
            Invoke-DattoEDRRequest -ResourceURI '/x' > $null
            $Global:Invoke_DattoEDRRequest_Parameters.Headers['Authorization'] | Should -Be '*******'
            ($Global:Invoke_DattoEDRRequest_Parameters | ConvertTo-Json -Depth 4) | Should -Not -Match 'test-token'
        }

    }

    Context "[ $CommandName ] response handling" {

        BeforeEach {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('[{"id":"1"},{"id":"2"}]'))
                }
            }
        }

        It "Returns the items of an array response" {
            $Result = @(Invoke-DattoEDRRequest -ResourceURI '/x')
            $Result.Count | Should -Be 2
            $Result[0].id | Should -Be '1'
        }

        It "Returns an array response with one item" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('[{"id":"1"}]'))
                }
            }
            @(Invoke-DattoEDRRequest -ResourceURI '/x').Count | Should -Be 1
        }

        It "Returns nothing for an empty array response" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('[]'))
                }
            }
            @(Invoke-DattoEDRRequest -ResourceURI '/x').Count | Should -Be 0
        }

        It "Returns an object response as is, including a property named data" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"count":25,"data":{"a":1}}'))
                }
            }
            $Result = Invoke-DattoEDRRequest -ResourceURI '/x'
            $Result.count | Should -Be 25
            $Result.data.a | Should -Be 1
        }

        It "Returns an empty object for an empty response" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 204
                    Headers             = @{}
                    RawContentStream    = [System.IO.MemoryStream]::new([byte[]]@())
                }
            }
            $Result = Invoke-DattoEDRRequest -ResourceURI '/x'
            $Result | Should -BeOfType [System.Management.Automation.PSCustomObject]
            @($Result.PSObject.Properties).Count | Should -Be 0
        }

        It "Returns text responses as a string" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'text/csv' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes("id,name`n1,test"))
                }
            }
            $Result = Invoke-DattoEDRRequest -ResourceURI '/x'
            $Result | Should -BeOfType [string]
            $Result | Should -Match 'id,name'
        }

        It "Decodes non ASCII characters as UTF-8" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"name":"Caf' + [char]0x00E9 + '"}'))
                }
            }
            (Invoke-DattoEDRRequest -ResourceURI '/x').name | Should -Be ('Caf' + [char]0x00E9)
        }

    }

    Context "[ $CommandName ] paging" {

        BeforeEach {
            # Pages are returned based on the skip property of the filter
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('[{"id":"1"},{"id":"2"}]'))
                }
            }
            Mock Invoke-WebRequest -ModuleName $ModuleName -ParameterFilter { $Uri.AbsoluteUri -match 'skip%22%3A2' } {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('[{"id":"3"}]'))
                }
            }
        }

        It "Returns only the first page by default" {
            @(Invoke-DattoEDRRequest -ResourceURI '/x' -UriFilter @{ filter = @{ limit = 2 } }).Count | Should -Be 2
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
        }

        It "Pages with the limit & skip properties of the filter with -AllResults" {
            $Result = @(Invoke-DattoEDRRequest -ResourceURI '/x' -UriFilter @{ filter = @{ limit = 2 } } -AllResults)
            $Result.Count | Should -Be 3
            $Result.id | Should -Be @('1', '2', '3')
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 2 -Exactly
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Uri.AbsoluteUri -match 'skip%22%3A2' }
        }

        It "Keeps the other properties of a JSON string filter" {
            @(Invoke-DattoEDRRequest -ResourceURI '/x' -UriFilter @{ filter = '{"where":{"name":"a"},"limit":2}' } -AllResults).Count | Should -Be 3
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 2 -Exactly -ParameterFilter { $Uri.AbsoluteUri -match 'where%22%3A%7B%22name%22%3A%22a%22%7D' }
        }

        It "Uses the page size when the filter does not have a limit" {
            Invoke-DattoEDRRequest -ResourceURI '/x' -AllResults -PageSize 50 > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Uri.AbsoluteUri -match 'limit%22%3A50' }
        }

        It "Starts at the skip property of the filter" {
            Invoke-DattoEDRRequest -ResourceURI '/x' -UriFilter @{ filter = @{ limit = 5; skip = 10 } } -AllResults > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Uri.AbsoluteUri -match 'skip%22%3A10' }
        }

        It "Returns a response that is not an array as is with -AllResults" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"count":9}'))
                }
            }
            (Invoke-DattoEDRRequest -ResourceURI '/x' -AllResults).count | Should -Be 9
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
        }

    }

    Context "[ $CommandName ] error handling" {

        It "Does not retry a [ <Status> ] response" -ForEach @(
            @{ Status = 400 }, @{ Status = 401 }, @{ Status = 403 }, @{ Status = 404 }
        ) {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $Ex = [FakeHttpException]::new('failure')
                $Ex.Response = [PSCustomObject]@{ StatusCode = [int]($Uri -replace '.*status=', ''); Headers = @{} }
                throw $Ex
            }
            { Invoke-DattoEDRRequest -ResourceURI '/x' -UriFilter @{ status = $Status } -WarningAction SilentlyContinue } | Should -Throw "*[ $Status ]*"
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
            Should -Invoke Start-Sleep -ModuleName $ModuleName -Times 0 -Exactly
        }

        It "Retries a 503 response & then succeeds" {
            InModuleScope $ModuleName { $script:DattoEDRTestAttempt = 0 }
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $script:DattoEDRTestAttempt++
                if ($script:DattoEDRTestAttempt -lt 2) {
                    $Ex = [FakeHttpException]::new('unavailable')
                    $Ex.Response = [PSCustomObject]@{ StatusCode = 503; Headers = @{} }
                    throw $Ex
                }
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"ok":true}'))
                }
            }
            (Invoke-DattoEDRRequest -ResourceURI '/x' -WarningAction SilentlyContinue).ok | Should -BeTrue
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 2 -Exactly
            Should -Invoke Start-Sleep -ModuleName $ModuleName -Times 1 -Exactly
        }

        It "Honors the Retry-After header when rate limited" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $Ex = [FakeHttpException]::new('rate limited')
                $Ex.Response = [PSCustomObject]@{ StatusCode = 429; Headers = @{ 'Retry-After' = '7' } }
                throw $Ex
            }
            { Invoke-DattoEDRRequest -ResourceURI '/x' -WarningAction SilentlyContinue } | Should -Throw '*Maximum retry attempts*'
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 3 -Exactly
            Should -Invoke Start-Sleep -ModuleName $ModuleName -ParameterFilter { $Seconds -eq 7 } -Times 2 -Exactly
        }

        It "Uses the API error detail in the exception message" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $Ex = [FakeHttpException]::new('failure')
                $Ex.Response = [PSCustomObject]@{ StatusCode = 400; Headers = @{} }
                $Record = [System.Management.Automation.ErrorRecord]::new($Ex, 'ApiError', [System.Management.Automation.ErrorCategory]::InvalidOperation, $null)
                $Record.ErrorDetails = [System.Management.Automation.ErrorDetails]::new('{"error":{"statusCode":400,"name":"Error","message":"limit is too large"}}')
                throw $Record
            }
            { Invoke-DattoEDRRequest -ResourceURI '/x' -WarningAction SilentlyContinue } | Should -Throw '*limit is too large*'
        }

    }

}
