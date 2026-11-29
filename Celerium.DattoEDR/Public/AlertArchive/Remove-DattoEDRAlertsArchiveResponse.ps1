function Remove-DattoEDRAlertsArchiveResponse {
<#
    .SYNOPSIS
        Deletes all response of this model

    .DESCRIPTION
        The Remove-DattoEDRAlertsArchiveResponse cmdlet invokes the DELETE method of the /api/AlertsArchive/{id}/response endpoint (Deletes all response of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        AlertArchive id

    .EXAMPLE
        Remove-DattoEDRAlertsArchiveResponse -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/AlertsArchive/{id}/response endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/AlertsArchive/{id}/response

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertArchive/Remove-DattoEDRAlertsArchiveResponse.html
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

        $ResourceUri = "/api/AlertsArchive/$([System.Uri]::EscapeDataString($Id))/response"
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
