function Remove-DattoEDRAlertDetailsResponse {
<#
    .SYNOPSIS
        Deletes all response of this model

    .DESCRIPTION
        The Remove-DattoEDRAlertDetailsResponse cmdlet invokes the DELETE method of the /api/AlertDetails/{id}/response endpoint (Deletes all response of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        AlertDetail id

    .EXAMPLE
        Remove-DattoEDRAlertDetailsResponse -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/AlertDetails/{id}/response endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/AlertDetails/{id}/response

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertDetail/Remove-DattoEDRAlertDetailsResponse.html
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

        $ResourceUri = "/api/AlertDetails/$([System.Uri]::EscapeDataString($Id))/response"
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
