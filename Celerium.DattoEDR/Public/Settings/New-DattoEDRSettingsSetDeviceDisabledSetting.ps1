function New-DattoEDRSettingsSetDeviceDisabledSetting {
<#
    .SYNOPSIS
        Calls the POST method of the /api/Settings/setDeviceDisabledSetting endpoint

    .DESCRIPTION
        The New-DattoEDRSettingsSetDeviceDisabledSetting cmdlet invokes the POST method of the /api/Settings/setDeviceDisabledSetting endpoint (Calls the /api/Settings/setDeviceDisabledSetting endpoint)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - id (string)
        - name (string)
        - value (string)

    .EXAMPLE
        New-DattoEDRSettingsSetDeviceDisabledSetting -Data @{} -WhatIf

        Shows the POST request to the /api/Settings/setDeviceDisabledSetting endpoint without sending it

    .NOTES
        Endpoint : POST /api/Settings/setDeviceDisabledSetting

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/New-DattoEDRSettingsSetDeviceDisabledSetting.html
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

        $ResourceUri = "/api/Settings/setDeviceDisabledSetting"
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
