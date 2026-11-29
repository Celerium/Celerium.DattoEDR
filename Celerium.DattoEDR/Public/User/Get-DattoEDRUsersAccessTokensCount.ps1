function Get-DattoEDRUsersAccessTokensCount {
<#
    .SYNOPSIS
        Counts accessTokens of UserIdentity

    .DESCRIPTION
        The Get-DattoEDRUsersAccessTokensCount cmdlet invokes the GET method of the /api/users/{id}/accessTokens/count endpoint (Counts accessTokens of UserIdentity)

    .PARAMETER Id
        UserIdentity id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRUsersAccessTokensCount -Id '1234567890'

        Returns the result of the /api/users/{id}/accessTokens/count endpoint

    .NOTES
        Endpoint : GET /api/users/{id}/accessTokens/count

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Get-DattoEDRUsersAccessTokensCount.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/accessTokens/count"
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
