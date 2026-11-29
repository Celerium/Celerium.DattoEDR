function Remove-DattoEDRUsersPersonalAccessTokensById {
<#
    .SYNOPSIS
        Delete a related item by id for personalAccessTokens

    .DESCRIPTION
        The Remove-DattoEDRUsersPersonalAccessTokensById cmdlet invokes the DELETE method of the /api/users/{id}/personalAccessTokens/{fk} endpoint (Delete a related item by id for personalAccessTokens)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        UserIdentity id

    .PARAMETER Fk
        Foreign key for personalAccessTokens

    .EXAMPLE
        Remove-DattoEDRUsersPersonalAccessTokensById -Id '1234567890' -Fk '1234567890' -WhatIf

        Shows the DELETE request to the /api/users/{id}/personalAccessTokens/{fk} endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/users/{id}/personalAccessTokens/{fk}

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Remove-DattoEDRUsersPersonalAccessTokensById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Fk
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/personalAccessTokens/$([System.Uri]::EscapeDataString($Fk))"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'

        $InvokeParams = @{
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
