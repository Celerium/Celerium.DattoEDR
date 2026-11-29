function Remove-DattoEDRRuleOverridesById {
<#
    .SYNOPSIS
        Delete override for a rule (admin only)

    .DESCRIPTION
        The Remove-DattoEDRRuleOverridesById cmdlet invokes the DELETE method of the /api/RuleOverrides/{id} endpoint (Delete override for a rule (admin only))

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Defines the id value

    .EXAMPLE
        Remove-DattoEDRRuleOverridesById -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/RuleOverrides/{id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/RuleOverrides/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RuleOverride/Remove-DattoEDRRuleOverridesById.html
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

        $ResourceUri = "/api/RuleOverrides/$([System.Uri]::EscapeDataString($Id))"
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
