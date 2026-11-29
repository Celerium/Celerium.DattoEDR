function Remove-DattoEDRSuppressionRulesVersions {
<#
    .SYNOPSIS
        Deletes all versions of this model

    .DESCRIPTION
        The Remove-DattoEDRSuppressionRulesVersions cmdlet invokes the DELETE method of the /api/SuppressionRules/{id}/versions endpoint (Deletes all versions of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        SuppressionRule id

    .EXAMPLE
        Remove-DattoEDRSuppressionRulesVersions -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/SuppressionRules/{id}/versions endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/SuppressionRules/{id}/versions

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRule/Remove-DattoEDRSuppressionRulesVersions.html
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

        $ResourceUri = "/api/SuppressionRules/$([System.Uri]::EscapeDataString($Id))/versions"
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
