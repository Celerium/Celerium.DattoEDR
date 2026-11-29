function New-DattoEDRVsaConfigurationConnect {
<#
    .SYNOPSIS
        Set server URL and alert options for VSA integration

    .DESCRIPTION
        The New-DattoEDRVsaConfigurationConnect cmdlet invokes the POST method of the /api/VsaConfiguration/connect endpoint (Set server URL and alert options for VSA integration)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - id (number)
        - serverUrl (string)
        - severities (array)
        - sourceTypes (array)

    .EXAMPLE
        New-DattoEDRVsaConfigurationConnect -Data @{} -WhatIf

        Shows the POST request to the /api/VsaConfiguration/connect endpoint without sending it

    .NOTES
        Endpoint : POST /api/VsaConfiguration/connect

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/VsaConfiguration/New-DattoEDRVsaConfigurationConnect.html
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

        $ResourceUri = "/api/VsaConfiguration/connect"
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
