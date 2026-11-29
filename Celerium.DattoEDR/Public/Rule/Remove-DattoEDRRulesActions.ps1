function Remove-DattoEDRRulesActions {
<#
    .SYNOPSIS
        Deletes all actions of this model

    .DESCRIPTION
        The Remove-DattoEDRRulesActions cmdlet invokes the DELETE method of the /api/Rules/{id}/actions endpoint (Deletes all actions of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Rule id

    .EXAMPLE
        Remove-DattoEDRRulesActions -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/Rules/{id}/actions endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/Rules/{id}/actions

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Rule/Remove-DattoEDRRulesActions.html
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

        $ResourceUri = "/api/Rules/$([System.Uri]::EscapeDataString($Id))/actions"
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
