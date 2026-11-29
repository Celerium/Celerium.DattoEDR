function Remove-DattoEDROrganizationDetailsLocations {
<#
    .SYNOPSIS
        Deletes all locations of this model

    .DESCRIPTION
        The Remove-DattoEDROrganizationDetailsLocations cmdlet invokes the DELETE method of the /api/OrganizationDetails/{id}/locations endpoint (Deletes all locations of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        OrganizationDetail id

    .EXAMPLE
        Remove-DattoEDROrganizationDetailsLocations -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/OrganizationDetails/{id}/locations endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/OrganizationDetails/{id}/locations

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/OrganizationDetail/Remove-DattoEDROrganizationDetailsLocations.html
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

        $ResourceUri = "/api/OrganizationDetails/$([System.Uri]::EscapeDataString($Id))/locations"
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
