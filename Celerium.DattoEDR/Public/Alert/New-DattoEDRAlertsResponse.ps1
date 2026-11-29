function New-DattoEDRAlertsResponse {
<#
    .SYNOPSIS
        Handles AV alerts agent response actions

    .DESCRIPTION
        The New-DattoEDRAlertsResponse cmdlet invokes the POST method of the /api/Alerts/response endpoint (Handles AV alerts agent response actions)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - agentId (string)
        - archived (boolean)
        - avRatio (number)
        - batchId (string)
        - createdDate (string)
        - createdOn (string)
        - data (object)
        - description (string)
        - deviceId (string)
        - eventTime (string)
        - extensionSuccess (boolean)
        - fileRepId (string)
        - hostId (string)
        - hostScanId (string)
        - hostname (string)
        - id (string)
        - ip (string)
        - itemId (string)
        - managed (boolean)
        - mitreId (string)
        - mitreTactic (string)
        - name (string)
        - organizationId (string)
        - organizationName (string)
        - pulsewayId (string)
        - responseData (string)
        - rmmAccountId (string)
        - rmmSiteId (string)
        - scanId (string)
        - search (string)

    .EXAMPLE
        New-DattoEDRAlertsResponse -Data @{} -WhatIf

        Shows the POST request to the /api/Alerts/response endpoint without sending it

    .NOTES
        Endpoint : POST /api/Alerts/response

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Alert/New-DattoEDRAlertsResponse.html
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

        $ResourceUri = "/api/Alerts/response"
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
