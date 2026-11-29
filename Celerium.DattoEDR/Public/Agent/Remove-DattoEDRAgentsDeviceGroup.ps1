function Remove-DattoEDRAgentsDeviceGroup {
<#
    .SYNOPSIS
        Deletes deviceGroup of this model

    .DESCRIPTION
        The Remove-DattoEDRAgentsDeviceGroup cmdlet invokes the DELETE method of the /api/Agents/{id}/deviceGroup endpoint (Deletes deviceGroup of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Agent id

    .EXAMPLE
        Remove-DattoEDRAgentsDeviceGroup -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/Agents/{id}/deviceGroup endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/Agents/{id}/deviceGroup

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Remove-DattoEDRAgentsDeviceGroup.html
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

        $ResourceUri = "/api/Agents/$([System.Uri]::EscapeDataString($Id))/deviceGroup"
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
