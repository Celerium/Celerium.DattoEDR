function Remove-DattoEDRAlertsArchiveResponseById {
<#
    .SYNOPSIS
        Delete a related item by id for response

    .DESCRIPTION
        The Remove-DattoEDRAlertsArchiveResponseById cmdlet invokes the DELETE method of the /api/AlertsArchive/{id}/response/{fk} endpoint (Delete a related item by id for response)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        AlertArchive id

    .PARAMETER Fk
        Foreign key for response

    .EXAMPLE
        Remove-DattoEDRAlertsArchiveResponseById -Id '1234567890' -Fk '1234567890' -WhatIf

        Shows the DELETE request to the /api/AlertsArchive/{id}/response/{fk} endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/AlertsArchive/{id}/response/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertArchive/Remove-DattoEDRAlertsArchiveResponseById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Fk
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/AlertsArchive/$([System.Uri]::EscapeDataString($Id))/response/$([System.Uri]::EscapeDataString($Fk))"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk'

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
