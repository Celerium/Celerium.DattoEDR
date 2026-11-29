function Remove-DattoEDRBoxAccountsComments {
<#
    .SYNOPSIS
        Deletes all comments of this model

    .DESCRIPTION
        The Remove-DattoEDRBoxAccountsComments cmdlet invokes the DELETE method of the /api/BoxAccounts/{id}/comments endpoint (Deletes all comments of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        BoxAccount id

    .EXAMPLE
        Remove-DattoEDRBoxAccountsComments -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/BoxAccounts/{id}/comments endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/BoxAccounts/{id}/comments

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxAccount/Remove-DattoEDRBoxAccountsComments.html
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

        $ResourceUri = "/api/BoxAccounts/$([System.Uri]::EscapeDataString($Id))/comments"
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
