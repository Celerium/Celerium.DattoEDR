function Remove-DattoEDRAlertsAllAgentpolicyassignments {
<#
    .SYNOPSIS
        Deletes all agentpolicyassignments of this model

    .DESCRIPTION
        The Remove-DattoEDRAlertsAllAgentpolicyassignments cmdlet invokes the DELETE method of the /api/alertsAll/{id}/agentpolicyassignments endpoint (Deletes all agentpolicyassignments of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        AlertAll id

    .EXAMPLE
        Remove-DattoEDRAlertsAllAgentpolicyassignments -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/alertsAll/{id}/agentpolicyassignments endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/alertsAll/{id}/agentpolicyassignments

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertAll/Remove-DattoEDRAlertsAllAgentpolicyassignments.html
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

        $ResourceUri = "/api/alertsAll/$([System.Uri]::EscapeDataString($Id))/agentpolicyassignments"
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
