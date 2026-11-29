function Remove-DattoEDRLocationDetailsAgents {
<#
    .SYNOPSIS
        Deletes all agents of this model

    .DESCRIPTION
        The Remove-DattoEDRLocationDetailsAgents cmdlet invokes the DELETE method of the /api/LocationDetails/{id}/agents endpoint (Deletes all agents of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        LocationDetail id

    .EXAMPLE
        Remove-DattoEDRLocationDetailsAgents -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/LocationDetails/{id}/agents endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/LocationDetails/{id}/agents

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/LocationDetail/Remove-DattoEDRLocationDetailsAgents.html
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

        $ResourceUri = "/api/LocationDetails/$([System.Uri]::EscapeDataString($Id))/agents"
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
