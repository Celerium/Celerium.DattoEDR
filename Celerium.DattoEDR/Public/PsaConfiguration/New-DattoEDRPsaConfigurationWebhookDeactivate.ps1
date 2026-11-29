function New-DattoEDRPsaConfigurationWebhookDeactivate {
<#
    .SYNOPSIS
        Calls the POST method of the /api/PsaConfiguration/webhook/deactivate endpoint

    .DESCRIPTION
        The New-DattoEDRPsaConfigurationWebhookDeactivate cmdlet invokes the POST method of the /api/PsaConfiguration/webhook/deactivate endpoint (Calls the /api/PsaConfiguration/webhook/deactivate endpoint)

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
        New-DattoEDRPsaConfigurationWebhookDeactivate -Data @{} -WhatIf

        Shows the POST request to the /api/PsaConfiguration/webhook/deactivate endpoint without sending it

    .NOTES
        Endpoint : POST /api/PsaConfiguration/webhook/deactivate

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/New-DattoEDRPsaConfigurationWebhookDeactivate.html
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

        $ResourceUri = "/api/PsaConfiguration/webhook/deactivate"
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
