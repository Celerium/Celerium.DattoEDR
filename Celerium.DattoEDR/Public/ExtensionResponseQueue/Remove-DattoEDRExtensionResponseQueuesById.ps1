function Remove-DattoEDRExtensionResponseQueuesById {
<#
    .SYNOPSIS
        Delete a model instance by {{id}} from the data source

    .DESCRIPTION
        The Remove-DattoEDRExtensionResponseQueuesById cmdlet invokes the DELETE method of the /api/ExtensionResponseQueues/{id} endpoint (Delete a model instance by {{id}} from the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Model id

    .EXAMPLE
        Remove-DattoEDRExtensionResponseQueuesById -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/ExtensionResponseQueues/{id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/ExtensionResponseQueues/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponseQueue/Remove-DattoEDRExtensionResponseQueuesById.html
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

        $ResourceUri = "/api/ExtensionResponseQueues/$([System.Uri]::EscapeDataString($Id))"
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
