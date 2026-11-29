function New-DattoEDRPsaConfigurationWebhookCallback {
<#
    .SYNOPSIS
        Calls the POST method of the /api/PsaConfiguration/webhook/callback endpoint

    .DESCRIPTION
        The New-DattoEDRPsaConfigurationWebhookCallback cmdlet invokes the POST method of the /api/PsaConfiguration/webhook/callback endpoint (Calls the /api/PsaConfiguration/webhook/callback endpoint)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - enabled (boolean)
        - id (number)
        - issueTypeId (string)
        - queueId (string)
        - secret (string)
        - severities (array)
        - sourceTypes (array)
        - username (string)

    .EXAMPLE
        New-DattoEDRPsaConfigurationWebhookCallback -Data @{} -WhatIf

        Shows the POST request to the /api/PsaConfiguration/webhook/callback endpoint without sending it

    .NOTES
        Endpoint : POST /api/PsaConfiguration/webhook/callback

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/New-DattoEDRPsaConfigurationWebhookCallback.html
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

        $ResourceUri = "/api/PsaConfiguration/webhook/callback"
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
