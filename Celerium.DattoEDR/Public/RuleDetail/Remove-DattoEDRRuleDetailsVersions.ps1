function Remove-DattoEDRRuleDetailsVersions {
<#
    .SYNOPSIS
        Deletes all versions of this model

    .DESCRIPTION
        The Remove-DattoEDRRuleDetailsVersions cmdlet invokes the DELETE method of the /api/RuleDetails/{id}/versions endpoint (Deletes all versions of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        RuleDetail id

    .EXAMPLE
        Remove-DattoEDRRuleDetailsVersions -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/RuleDetails/{id}/versions endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/RuleDetails/{id}/versions

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RuleDetail/Remove-DattoEDRRuleDetailsVersions.html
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

        $ResourceUri = "/api/RuleDetails/$([System.Uri]::EscapeDataString($Id))/versions"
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
