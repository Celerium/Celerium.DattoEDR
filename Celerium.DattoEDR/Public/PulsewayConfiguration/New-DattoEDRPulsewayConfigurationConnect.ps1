function New-DattoEDRPulsewayConfigurationConnect {
<#
    .SYNOPSIS
        Set server URL and alert options for PULSEWAY integration

    .DESCRIPTION
        The New-DattoEDRPulsewayConfigurationConnect cmdlet invokes the POST method of the /api/PulsewayConfiguration/connect endpoint (Set server URL and alert options for PULSEWAY integration)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - id (number)
        - serverUrl (string)
        - severities (array)
        - sourceTypes (array)

    .EXAMPLE
        New-DattoEDRPulsewayConfigurationConnect -Data @{} -WhatIf

        Shows the POST request to the /api/PulsewayConfiguration/connect endpoint without sending it

    .NOTES
        Endpoint : POST /api/PulsewayConfiguration/connect

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PulsewayConfiguration/New-DattoEDRPulsewayConfigurationConnect.html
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

        $ResourceUri = "/api/PulsewayConfiguration/connect"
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
