<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Get-DattoEDRSpec.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2025-11-13
        Updated: 2026-11-21
        EMAIL:   celerium@Celerium.org

    TODO:

.SYNOPSIS
    Downloads the latest online DattoEDR OpenAPI spec to the docs folder

.DESCRIPTION
    The Get-DattoEDRSpec.ps1 script downloads the OpenAPI spec that is hosted by a DattoEDR
    console (https://<your-console>/explorer/openapi.json) and saves it to the docs folder
    with the following naming convention:

        {product}-{version}.json

    The product is DattoEDR & the version is the info.version value of the spec, such as DattoEDR-1.0.0.json

    The script never overwrites a different file without keeping it. When a file with the same
    name already exists & is different, the existing file is copied to build\Archive\<date> first.
    When the existing file is identical nothing is changed

    The New-PublicFunctions.ps1 & Compare-DattoEDRSpec.ps1 scripts use the newest spec (highest
    version) in the docs folder, so after a download run New-PublicFunctions.ps1 to regenerate the
    functions

    The script works on Windows PowerShell 5.1, PowerShell 7+, Linux, & macOS

.PARAMETER Uri
    Url of the online OpenAPI spec

    By default the spec of your DattoEDR console is used (<console>/explorer/openapi.json). The console
    is read from the DATTOEDR_BASE_URI environment variable (the older DattoEDR_BASE_URI name is also
    accepted) or from the base URI that was set with Add-DattoEDRBaseURI in the current session

    The script throws when no console is defined, there is no public default console

.PARAMETER ReferencePath
    Uses a local spec file instead of downloading one, helpful for testing or offline use

.PARAMETER Product
    The product name used in the file name

    Default value: DattoEDR

.PARAMETER OutputPath
    The folder to save the spec in

    Default value: the docs folder of the repository

.PARAMETER ApiKey
    Optional API token as a SecureString that is sent as the Authorization header

    The openapi.json file is normally available without a token

.EXAMPLE
    .\Get-DattoEDRSpec.ps1

    Downloads the online spec & saves it as docs\DattoEDR-<version>.json

.EXAMPLE
    .\Get-DattoEDRSpec.ps1 -Uri https://example.infocyte.com/explorer/openapi.json -Verbose

    Downloads the spec of a specific console & shows the progress

.EXAMPLE
    .\Get-DattoEDRSpec.ps1 -WhatIf

    Shows what would be saved without writing any files

.INPUTS
    N/A

.OUTPUTS
    PSCustomObject

.LINK
    https://celerium.org

#>

<############################################################################################
                                        Code
############################################################################################>
#Requires -Version 5.1

#Region     [ Parameters ]

[CmdletBinding(DefaultParameterSetName = 'Online', SupportsShouldProcess = $true)]
    param (
        [Parameter(Mandatory = $false, ParameterSetName = 'Online')]
        [ValidateNotNullOrEmpty()]
        [string]$Uri,

        [Parameter(Mandatory = $true, ParameterSetName = 'File')]
        [ValidateNotNullOrEmpty()]
        [string]$ReferencePath,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$Product = 'DattoEDR',

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$OutputPath,

        [Parameter(Mandatory = $false, ParameterSetName = 'Online')]
        [securestring]$ApiKey
    )

#EndRegion  [ Parameters ]

Write-Verbose ''
Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$StartDate = Get-Date

#Region     [ Prerequisites ]

$RootPath = Split-Path -Path $PSScriptRoot -Parent
if (-not $OutputPath) { $OutputPath = Join-Path -Path $RootPath -ChildPath 'docs' }

if ($PSCmdlet.ParameterSetName -eq 'Online' -and -not $Uri) {
    # Every DattoEDR tenant has its own console, the uppercase environment variable is preferred & the older name still works
    $ConsoleUri = if ($env:DATTOEDR_BASE_URI) { $env:DATTOEDR_BASE_URI }
                  elseif ($env:DattoEDR_BASE_URI) { $env:DattoEDR_BASE_URI }
                  elseif ($DattoEDRModuleBaseUri) { $DattoEDRModuleBaseUri }

    $ParsedUri = $null
    if (-not $ConsoleUri) { throw 'The DattoEDR console is not defined, set the DATTOEDR_BASE_URI environment variable (such as https://example.infocyte.com) or use -Uri' }
    if (-not [System.Uri]::TryCreate("$ConsoleUri".Trim(), [System.UriKind]::Absolute, [ref]$ParsedUri)) { throw "The DattoEDR console [ $ConsoleUri ] is not a valid absolute url" }

    $Uri = $ParsedUri.GetLeftPart([System.UriPartial]::Authority) + '/explorer/openapi.json'
}

#EndRegion  [ Prerequisites ]

#Region     [ Download ]

Write-Verbose " - (1/3) - $(Get-Date -Format MM-dd-HH:mm) - Getting the spec"

if ($PSCmdlet.ParameterSetName -eq 'File') {

    if (-not (Test-Path -Path $ReferencePath -PathType Leaf)) { throw "The reference spec was not found at [ $ReferencePath ]" }

    $Source = $ReferencePath
    $Bytes  = [System.IO.File]::ReadAllBytes($ReferencePath)

}
else {

    $Source = $Uri

    # Windows PowerShell does not always negotiate TLS 1.2 by default
    if ($PSEdition -eq 'Desktop') {
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    }

    $Request = @{ Uri = $Uri; Method = 'GET'; UseBasicParsing = $true; ErrorAction = 'Stop'; Headers = @{ Accept = 'application/json' } }
    if ($ApiKey) { $Request.Headers['Authorization'] = [System.Net.NetworkCredential]::new('', $ApiKey).Password }

    try { $Response = Invoke-WebRequest @Request }
    catch { throw "Unable to download the spec from [ $Uri ] - $($_.Exception.Message)" }

    $Bytes = $Response.RawContentStream.ToArray()

}

#EndRegion  [ Download ]

#Region     [ Validate ]

Write-Verbose " - (2/3) - $(Get-Date -Format MM-dd-HH:mm) - Validating the spec"

try { $Spec = [System.Text.Encoding]::UTF8.GetString($Bytes).TrimStart([char]0xFEFF) | ConvertFrom-Json -ErrorAction Stop }
catch { throw "The spec from [ $Source ] is not valid JSON - $($_.Exception.Message)" }

if (-not $Spec.openapi -and -not $Spec.swagger) { throw "The file from [ $Source ] is not an OpenAPI spec, it does not have an openapi or swagger property" }
if (-not $Spec.paths -or @($Spec.paths.PSObject.Properties).Count -eq 0) { throw "The spec from [ $Source ] does not have any paths" }
if (-not $Spec.info.version) { throw "The spec from [ $Source ] does not have an info.version value" }

# Only characters that are safe in a file name on Windows, Linux, & macOS are kept
$Version    = ("$($Spec.info.version)").Trim() -replace '[^A-Za-z0-9._+-]', '_'
$FileName   = "$Product-$Version.json"
$FilePath   = Join-Path -Path $OutputPath -ChildPath $FileName

#EndRegion  [ Validate ]

#Region     [ Save ]

Write-Verbose " - (3/3) - $(Get-Date -Format MM-dd-HH:mm) - Saving [ $FilePath ]"

$Status      = 'Created'
$ArchiveFile = $null

if (Test-Path -Path $FilePath -PathType Leaf) {

    $Existing = [System.IO.File]::ReadAllBytes($FilePath)

    $Sha        = [System.Security.Cryptography.SHA256]::Create()
    $SameFile   = [System.BitConverter]::ToString($Sha.ComputeHash($Existing)) -eq [System.BitConverter]::ToString($Sha.ComputeHash($Bytes))
    $Sha.Dispose()

    $Status = if ($SameFile) { 'Unchanged' } else { 'Replaced' }

}

if ($Status -eq 'Replaced') {

    # The previous file is kept so that nothing is lost
    $ArchiveFolder  = Join-Path -Path (Join-Path -Path (Join-Path -Path $RootPath -ChildPath 'build') -ChildPath 'Archive') -ChildPath (Get-Date -Format 'yyyyMMdd-HHmmss')
    $ArchiveFile    = Join-Path -Path $ArchiveFolder -ChildPath $FileName

    if ($PSCmdlet.ShouldProcess($FilePath, "Replace with the new spec (the existing file is copied to [ $ArchiveFile ])")) {
        New-Item -Path $ArchiveFolder -ItemType Directory -Force > $null
        Copy-Item -Path $FilePath -Destination $ArchiveFile -Force
        [System.IO.File]::WriteAllBytes($FilePath, $Bytes)
    }
    else { $ArchiveFile = $null }

}
elseif ($Status -eq 'Created') {

    if ($PSCmdlet.ShouldProcess($FilePath, 'Save the spec')) {
        if (-not (Test-Path -Path $OutputPath -PathType Container)) { New-Item -Path $OutputPath -ItemType Directory -Force > $null }
        [System.IO.File]::WriteAllBytes($FilePath, $Bytes)
    }

}

#EndRegion  [ Save ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$TimeToComplete = New-TimeSpan -Start $StartDate -End (Get-Date)
Write-Verbose 'Time to complete'
Write-Verbose ($TimeToComplete | Select-Object * -ExcludeProperty Ticks,Total*,Milli* | Out-String)

[PSCustomObject]@{
    Status      = $Status
    Path        = $FilePath
    Product     = $Product
    Version     = $Version
    Title       = "$($Spec.info.title)"
    Endpoints   = @($Spec.paths.PSObject.Properties).Count
    Source      = $Source
    ArchivePath = $ArchiveFile
}
