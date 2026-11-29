function Remove-DattoEDRExtensionResponseDetailsById {
<#
    .SYNOPSIS
        Delete a model instance by {{id}} from the data source

    .DESCRIPTION
        The Remove-DattoEDRExtensionResponseDetailsById cmdlet invokes the DELETE method of the /api/ExtensionResponseDetails/{id} endpoint (Delete a model instance by {{id}} from the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Model id

    .EXAMPLE
        Remove-DattoEDRExtensionResponseDetailsById -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/ExtensionResponseDetails/{id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/ExtensionResponseDetails/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponseDetail/Remove-DattoEDRExtensionResponseDetailsById.html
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

        $ResourceUri = "/api/ExtensionResponseDetails/$([System.Uri]::EscapeDataString($Id))"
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
