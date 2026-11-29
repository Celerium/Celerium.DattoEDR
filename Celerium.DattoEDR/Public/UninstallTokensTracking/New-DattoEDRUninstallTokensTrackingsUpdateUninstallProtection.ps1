function New-DattoEDRUninstallTokensTrackingsUpdateUninstallProtection {
<#
    .SYNOPSIS
        enables or disables and sets uninstall token for organization

    .DESCRIPTION
        The New-DattoEDRUninstallTokensTrackingsUpdateUninstallProtection cmdlet invokes the POST method of the /api/UninstallTokensTrackings/updateUninstallProtection endpoint (enables or disables and sets uninstall token for organization)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - createdOn (string)
        - id (string)
        - organizationId (string)
        - token (string)

    .EXAMPLE
        New-DattoEDRUninstallTokensTrackingsUpdateUninstallProtection -Data @{} -WhatIf

        Shows the POST request to the /api/UninstallTokensTrackings/updateUninstallProtection endpoint without sending it

    .NOTES
        Endpoint : POST /api/UninstallTokensTrackings/updateUninstallProtection

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UninstallTokensTracking/New-DattoEDRUninstallTokensTrackingsUpdateUninstallProtection.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true)]
        [object]$Data
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/api/UninstallTokensTrackings/updateUninstallProtection"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
