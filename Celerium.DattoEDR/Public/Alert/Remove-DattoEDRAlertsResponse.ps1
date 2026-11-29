function Remove-DattoEDRAlertsResponse {
<#
    .SYNOPSIS
        Deletes all response of this model

    .DESCRIPTION
        The Remove-DattoEDRAlertsResponse cmdlet invokes the DELETE method of the /api/Alerts/{id}/response endpoint (Deletes all response of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Alert id

    .EXAMPLE
        Remove-DattoEDRAlertsResponse -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/Alerts/{id}/response endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/Alerts/{id}/response

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Alert/Remove-DattoEDRAlertsResponse.html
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

        $ResourceUri = "/api/Alerts/$([System.Uri]::EscapeDataString($Id))/response"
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
