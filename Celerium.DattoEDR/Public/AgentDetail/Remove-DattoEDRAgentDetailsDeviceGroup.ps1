function Remove-DattoEDRAgentDetailsDeviceGroup {
<#
    .SYNOPSIS
        Deletes deviceGroup of this model

    .DESCRIPTION
        The Remove-DattoEDRAgentDetailsDeviceGroup cmdlet invokes the DELETE method of the /api/AgentDetails/{id}/deviceGroup endpoint (Deletes deviceGroup of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        AgentDetail id

    .EXAMPLE
        Remove-DattoEDRAgentDetailsDeviceGroup -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/AgentDetails/{id}/deviceGroup endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/AgentDetails/{id}/deviceGroup

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentDetail/Remove-DattoEDRAgentDetailsDeviceGroup.html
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

        $ResourceUri = "/api/AgentDetails/$([System.Uri]::EscapeDataString($Id))/deviceGroup"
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
