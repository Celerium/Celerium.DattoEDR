function Remove-DattoEDRPolicyDetailsScheduledScanJob {
<#
    .SYNOPSIS
        Deletes all scheduledScanJob of this model

    .DESCRIPTION
        The Remove-DattoEDRPolicyDetailsScheduledScanJob cmdlet invokes the DELETE method of the /api/PolicyDetails/{id}/scheduledScanJob endpoint (Deletes all scheduledScanJob of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        PolicyDetail id

    .EXAMPLE
        Remove-DattoEDRPolicyDetailsScheduledScanJob -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/PolicyDetails/{id}/scheduledScanJob endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/PolicyDetails/{id}/scheduledScanJob

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PolicyDetail/Remove-DattoEDRPolicyDetailsScheduledScanJob.html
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

        $ResourceUri = "/api/PolicyDetails/$([System.Uri]::EscapeDataString($Id))/scheduledScanJob"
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
