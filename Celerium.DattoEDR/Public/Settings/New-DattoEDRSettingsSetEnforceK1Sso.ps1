function New-DattoEDRSettingsSetEnforceK1Sso {
<#
    .SYNOPSIS
        sets K1 SSO enforcement setting

    .DESCRIPTION
        The New-DattoEDRSettingsSetEnforceK1Sso cmdlet invokes the POST method of the /api/Settings/setEnforceK1Sso endpoint (sets K1 SSO enforcement setting)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - id (string)
        - name (string)
        - value (string)

    .EXAMPLE
        New-DattoEDRSettingsSetEnforceK1Sso -Data @{} -WhatIf

        Shows the POST request to the /api/Settings/setEnforceK1Sso endpoint without sending it

    .NOTES
        Endpoint : POST /api/Settings/setEnforceK1Sso

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/New-DattoEDRSettingsSetEnforceK1Sso.html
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

        $ResourceUri = "/api/Settings/setEnforceK1Sso"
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
