function Add-DattoEDRAPIKey {
<#
    .SYNOPSIS
        Sets your API token used to authenticate all API calls

    .DESCRIPTION
        The Add-DattoEDRAPIKey cmdlet sets your API token which is used to
        authenticate all API calls made to DattoEDR

        The token is stored in memory as a SecureString

        DattoEDR API tokens can be created in the DattoEDR console
            Admin > Users & Tokens > API Tokens (admins)
            My Settings > API Tokens (all other users)

        The token is shown only once and expires one year after it is created. The token is sent
        as the raw value of the Authorization header (no "Bearer " prefix)

        Use a token of a user that only has the minimum read-only permissions that are required

    .PARAMETER ApiKey
        Plain text API token

        If not defined the cmdlet will prompt you to enter the API token which
        will be stored as a SecureString

    .PARAMETER ApiKeySecureString
        Input a SecureString object containing the API token

    .EXAMPLE
        Add-DattoEDRAPIKey

        Prompts to enter in the API token which will be stored as a SecureString

    .EXAMPLE
        Add-DattoEDRAPIKey -ApiKey '12345'

        Converts the string to a SecureString and stores it in the global variable

    .EXAMPLE
        '12345' | Add-DattoEDRAPIKey

        The API token is passed in from the pipeline

    .EXAMPLE
        Add-DattoEDRAPIKey -ApiKeySecureString (Read-Host -AsSecureString)

        Stores an existing SecureString object

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Internal/Add-DattoEDRAPIKey.html
#>

    [CmdletBinding(DefaultParameterSetName = 'AsPlainText')]
    [Alias('Set-DattoEDRAPIKey')]
    Param (
        [Parameter(Mandatory = $false, ValueFromPipeline = $true, ParameterSetName = 'AsPlainText')]
        [AllowEmptyString()]
        [string]$ApiKey,

        [Parameter(Mandatory = $true, ParameterSetName = 'AsSecureString')]
        [ValidateNotNullOrEmpty()]
        [securestring]$ApiKeySecureString
    )

    begin {}

    process {

        switch ($PSCmdlet.ParameterSetName) {

            'AsPlainText'       {
                if ($ApiKey) {
                    $SecureString = ConvertTo-SecureString $ApiKey -AsPlainText -Force
                }
                else {
                    $SecureString = Read-Host -Prompt 'Please enter your API token' -AsSecureString
                }
            }

            'AsSecureString'    { $SecureString = $ApiKeySecureString }

        }

        Set-Variable -Name 'DattoEDRModuleApiSecretKey' -Value $SecureString -Option ReadOnly -Scope Global -Force

    }

    end {}

}
