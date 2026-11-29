function Get-DattoEDRUsersPersonalAccessTokensCount {
<#
    .SYNOPSIS
        Counts personalAccessTokens of UserIdentity

    .DESCRIPTION
        The Get-DattoEDRUsersPersonalAccessTokensCount cmdlet invokes the GET method of the /api/users/{id}/personalAccessTokens/count endpoint (Counts personalAccessTokens of UserIdentity)

    .PARAMETER Id
        UserIdentity id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRUsersPersonalAccessTokensCount -Id '1234567890'

        Returns the result of the /api/users/{id}/personalAccessTokens/count endpoint

    .NOTES
        Endpoint : GET /api/users/{id}/personalAccessTokens/count

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Get-DattoEDRUsersPersonalAccessTokensCount.html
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

        $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/personalAccessTokens/count"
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
