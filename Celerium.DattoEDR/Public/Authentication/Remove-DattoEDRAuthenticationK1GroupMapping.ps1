function Remove-DattoEDRAuthenticationK1GroupMapping {
<#
    .SYNOPSIS
        removes k1 group mapping

    .DESCRIPTION
        The Remove-DattoEDRAuthenticationK1GroupMapping cmdlet invokes the DELETE method of the /api/Authentication/k1GroupMapping endpoint (removes k1 group mapping)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Defines the id value

    .EXAMPLE
        Remove-DattoEDRAuthenticationK1GroupMapping -WhatIf

        Shows the DELETE request to the /api/Authentication/k1GroupMapping endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/Authentication/k1GroupMapping

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Authentication/Remove-DattoEDRAuthenticationK1GroupMapping.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$Id
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Authentication/k1GroupMapping"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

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
