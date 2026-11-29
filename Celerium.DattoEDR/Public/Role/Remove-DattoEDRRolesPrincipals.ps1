function Remove-DattoEDRRolesPrincipals {
<#
    .SYNOPSIS
        Deletes all principals of this model

    .DESCRIPTION
        The Remove-DattoEDRRolesPrincipals cmdlet invokes the DELETE method of the /api/roles/{id}/principals endpoint (Deletes all principals of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        role id

    .EXAMPLE
        Remove-DattoEDRRolesPrincipals -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/roles/{id}/principals endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/roles/{id}/principals

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Role/Remove-DattoEDRRolesPrincipals.html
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

        $ResourceUri = "/api/roles/$([System.Uri]::EscapeDataString($Id))/principals"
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
