function Remove-DattoEDRAlertDetailsCommentsById {
<#
    .SYNOPSIS
        Delete a related item by id for comments

    .DESCRIPTION
        The Remove-DattoEDRAlertDetailsCommentsById cmdlet invokes the DELETE method of the /api/AlertDetails/{id}/comments/{fk} endpoint (Delete a related item by id for comments)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        AlertDetail id

    .PARAMETER Fk
        Foreign key for comments

    .EXAMPLE
        Remove-DattoEDRAlertDetailsCommentsById -Id '1234567890' -Fk '1234567890' -WhatIf

        Shows the DELETE request to the /api/AlertDetails/{id}/comments/{fk} endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/AlertDetails/{id}/comments/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertDetail/Remove-DattoEDRAlertDetailsCommentsById.html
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

        $ResourceUri = "/api/AlertDetails/$([System.Uri]::EscapeDataString($Id))/comments/$([System.Uri]::EscapeDataString($Fk))"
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
