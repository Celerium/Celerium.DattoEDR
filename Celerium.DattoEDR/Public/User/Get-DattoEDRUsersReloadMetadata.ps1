function Get-DattoEDRUsersReloadMetadata {
<#
    .SYNOPSIS
        Reloads token from authweb, updates user metadata

    .DESCRIPTION
        The Get-DattoEDRUsersReloadMetadata cmdlet invokes the GET method of the /api/users/{id}/reloadMetadata endpoint (Reloads token from authweb, updates user metadata)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        UserIdentity id

    .EXAMPLE
        Get-DattoEDRUsersReloadMetadata -Id '1234567890' -WhatIf

        Shows the GET request to the /api/users/{id}/reloadMetadata endpoint without sending it

    .NOTES
        Endpoint : GET /api/users/{id}/reloadMetadata

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Get-DattoEDRUsersReloadMetadata.html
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

        $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/reloadMetadata"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Destructive = $true
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (GET)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
