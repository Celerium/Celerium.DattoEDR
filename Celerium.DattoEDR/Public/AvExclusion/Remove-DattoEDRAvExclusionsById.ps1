function Remove-DattoEDRAvExclusionsById {
<#
    .SYNOPSIS
        Delete a model instance by {{id}} from the data source

    .DESCRIPTION
        The Remove-DattoEDRAvExclusionsById cmdlet invokes the DELETE method of the /api/AvExclusions/{id} endpoint (Delete a model instance by {{id}} from the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Model id

    .EXAMPLE
        Remove-DattoEDRAvExclusionsById -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/AvExclusions/{id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/AvExclusions/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AvExclusion/Remove-DattoEDRAvExclusionsById.html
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

        $ResourceUri = "/api/AvExclusions/$([System.Uri]::EscapeDataString($Id))"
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
