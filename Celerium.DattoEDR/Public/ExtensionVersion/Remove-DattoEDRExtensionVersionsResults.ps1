function Remove-DattoEDRExtensionVersionsResults {
<#
    .SYNOPSIS
        Deletes all results of this model

    .DESCRIPTION
        The Remove-DattoEDRExtensionVersionsResults cmdlet invokes the DELETE method of the /api/ExtensionVersions/{id}/results endpoint (Deletes all results of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        ExtensionVersion id

    .EXAMPLE
        Remove-DattoEDRExtensionVersionsResults -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/ExtensionVersions/{id}/results endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/ExtensionVersions/{id}/results

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionVersion/Remove-DattoEDRExtensionVersionsResults.html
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

        $ResourceUri = "/api/ExtensionVersions/$([System.Uri]::EscapeDataString($Id))/results"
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
