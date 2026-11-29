function Remove-DattoEDRPolicyDetailsScheduledScanJobById {
<#
    .SYNOPSIS
        Delete a related item by id for scheduledScanJob

    .DESCRIPTION
        The Remove-DattoEDRPolicyDetailsScheduledScanJobById cmdlet invokes the DELETE method of the /api/PolicyDetails/{id}/scheduledScanJob/{fk} endpoint (Delete a related item by id for scheduledScanJob)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        PolicyDetail id

    .PARAMETER Fk
        Foreign key for scheduledScanJob

    .EXAMPLE
        Remove-DattoEDRPolicyDetailsScheduledScanJobById -Id '1234567890' -Fk '1234567890' -WhatIf

        Shows the DELETE request to the /api/PolicyDetails/{id}/scheduledScanJob/{fk} endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/PolicyDetails/{id}/scheduledScanJob/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PolicyDetail/Remove-DattoEDRPolicyDetailsScheduledScanJobById.html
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

        $ResourceUri = "/api/PolicyDetails/$([System.Uri]::EscapeDataString($Id))/scheduledScanJob/$([System.Uri]::EscapeDataString($Fk))"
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
