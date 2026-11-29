function Get-DattoEDRPersonalAccessTokensUser {
<#
    .SYNOPSIS
        Fetches belongsTo relation user

    .DESCRIPTION
        The Get-DattoEDRPersonalAccessTokensUser cmdlet invokes the GET method of the /api/PersonalAccessTokens/{id}/user endpoint (Fetches belongsTo relation user)

    .PARAMETER Id
        PersonalAccessToken id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRPersonalAccessTokensUser -Id '1234567890'

        Returns the result of the /api/PersonalAccessTokens/{id}/user endpoint

    .NOTES
        Endpoint : GET /api/PersonalAccessTokens/{id}/user

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PersonalAccessToken/Get-DattoEDRPersonalAccessTokensUser.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [bool]$Refresh
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/PersonalAccessTokens/$([System.Uri]::EscapeDataString($Id))/user"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-DattoEDRRequest @InvokeParams

    }

    end {}

}
