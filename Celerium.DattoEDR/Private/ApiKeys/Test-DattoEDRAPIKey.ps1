function Test-DattoEDRAPIKey {
<#
    .SYNOPSIS
        Test the DattoEDR API token

    .DESCRIPTION
        The Test-DattoEDRAPIKey cmdlet tests the base URI & API token that
        are defined by the Add-DattoEDRBaseURI & Add-DattoEDRAPIKey cmdlets

        Helpful when needing to validate general functionality or when using
        RMM deployment tools

        The test makes a single GET request to the /api/Agents/count endpoint

        A 200 status code means the base URI & API token are valid. A 401 status code means
        the API token was not accepted & a 403 status code means the token is valid but is
        missing the permission to read agents

    .PARAMETER BaseUri
        Define the base URI for the DattoEDR API connection
        using DattoEDR's URI or a custom URI

        By default the value used is the one defined by the
        Add-DattoEDRBaseURI function

    .EXAMPLE
        Test-DattoEDRAPIKey

        Tests the base URI & API token that are defined by the
        Add-DattoEDRBaseURI & Add-DattoEDRAPIKey cmdlets

    .EXAMPLE
        Test-DattoEDRAPIKey -BaseUri https://myapi.gateway.celerium.org

        Tests the defined base URI & API token that was defined by
        the Add-DattoEDRAPIKey cmdlet

        The full test uri in this example is:
            https://myapi.gateway.celerium.org/api/Agents/count

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Internal/Test-DattoEDRAPIKey.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Test')]
    Param (
        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$BaseUri = $DattoEDRModuleBaseUri
    )

    begin { $ResourceUri = '/api/Agents/count' }

    process {

        if ([bool]$BaseUri -eq $false -or [bool](Get-DattoEDRAPIKey -WarningAction SilentlyContinue) -eq $false) {
            Write-Error "The BaseUri and or API token are not set. Please run the Add-DattoEDRAPIKey & Add-DattoEDRBaseURI cmdlets before running this function"
            return
        }

        $TargetUri = $BaseUri.TrimEnd('/') + $ResourceUri
        Write-Verbose "Testing API token against [ $TargetUri ]"

        # Windows PowerShell does not always negotiate TLS 1.2 by default
        if ($PSEdition -eq 'Desktop') {
            [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        }

        try {

            $Headers = @{
                'Authorization' = Get-DattoEDRAPIKey -AsPlainText
                'Accept'        = 'application/json'
            }

            $Parameters = @{
                'Method'            = 'GET'
                'Uri'               = $TargetUri
                'Headers'           = $Headers
                'UserAgent'         = $DattoEDRModuleUserAgent
                'UseBasicParsing'   = $true
            }

            $RestOutput = Invoke-WebRequest @Parameters -ErrorAction Stop

        }
        catch {

            # Windows PowerShell exposes StatusDescription, PowerShell Core exposes ReasonPhrase
            $Description = if ($PSEdition -eq 'Desktop') { $_.Exception.Response.StatusDescription } else { $_.Exception.Response.ReasonPhrase }

            [PSCustomObject]@{
                Method              = 'GET'
                StatusCode          = [int]$_.Exception.Response.StatusCode
                StatusDescription   = $Description
                Message             = $_.Exception.Message
                URI                 = $TargetUri
            }

        }
        finally {
            $Headers = $null
        }

        if ($RestOutput) {

            [PSCustomObject]@{
                StatusCode          = [int]$RestOutput.StatusCode
                StatusDescription   = $RestOutput.StatusDescription
                URI                 = $TargetUri
            }

        }

    }

    end {}

}
