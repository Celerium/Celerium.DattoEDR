function Remove-DattoEDRRolesPrincipalsById {
<#
    .SYNOPSIS
        Delete a related item by id for principals

    .DESCRIPTION
        The Remove-DattoEDRRolesPrincipalsById cmdlet invokes the DELETE method of the /api/roles/{id}/principals/{fk} endpoint (Delete a related item by id for principals)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        role id

    .PARAMETER Fk
        Foreign key for principals

    .EXAMPLE
        Remove-DattoEDRRolesPrincipalsById -Id '1234567890' -Fk '1234567890' -WhatIf

        Shows the DELETE request to the /api/roles/{id}/principals/{fk} endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/roles/{id}/principals/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Role/Remove-DattoEDRRolesPrincipalsById.html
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

        $ResourceUri = "/api/roles/$([System.Uri]::EscapeDataString($Id))/principals/$([System.Uri]::EscapeDataString($Fk))"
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
