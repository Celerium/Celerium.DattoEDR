function Remove-DattoEDRTargetsAgents {
<#
    .SYNOPSIS
        Deletes all agents of this model

    .DESCRIPTION
        The Remove-DattoEDRTargetsAgents cmdlet invokes the DELETE method of the /api/Targets/{id}/agents endpoint (Deletes all agents of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Target id

    .EXAMPLE
        Remove-DattoEDRTargetsAgents -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/Targets/{id}/agents endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/Targets/{id}/agents

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Target/Remove-DattoEDRTargetsAgents.html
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

        $ResourceUri = "/api/Targets/$([System.Uri]::EscapeDataString($Id))/agents"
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
