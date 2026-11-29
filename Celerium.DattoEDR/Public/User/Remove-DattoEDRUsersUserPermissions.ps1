function Remove-DattoEDRUsersUserPermissions {
<#
    .SYNOPSIS
        Deletes all userPermissions of this model

    .DESCRIPTION
        The Remove-DattoEDRUsersUserPermissions cmdlet invokes the DELETE method of the /api/users/{id}/userPermissions endpoint (Deletes all userPermissions of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        UserIdentity id

    .EXAMPLE
        Remove-DattoEDRUsersUserPermissions -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/users/{id}/userPermissions endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/users/{id}/userPermissions

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Remove-DattoEDRUsersUserPermissions.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/userPermissions"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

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
