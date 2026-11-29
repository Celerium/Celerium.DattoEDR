function New-DattoEDRAgentDetailsCsv {
<#
    .SYNOPSIS
        Downloads CSV data for the specified filter

    .DESCRIPTION
        The New-DattoEDRAgentDetailsCsv cmdlet invokes the POST method of the /api/AgentDetails/csv endpoint (Downloads CSV data for the specified filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - active (boolean)
        - activeSortKey (number)
        - alertCount (number)
        - authorized (boolean)
        - authorizedSortKey (number)
        - data (object)
        - dattoAvEnabled (boolean)
        - desktopUiEnabled (boolean)
        - deviceGroupId (string)
        - deviceGroupName (string)
        - deviceId (string)
        - dnsSecureEnabled (boolean)
        - dnsSecureLastEnabled (string)
        - eppData (object)
        - hasAvLicense (boolean)
        - hasEdrLicense (boolean)
        - heartbeat (string)
        - hostname (string)
        - id (string)
        - ip (string)
        - ipPub (string)
        - ipstring (string)
        - ipstringPub (string)
        - isolated (boolean)
        - lastAvScanTime (string)
        - lastAvScanType (string)
        - locationId (string)
        - locationName (string)
        - markedForUninstall (boolean)
        - markedForUpdate (boolean)

    .EXAMPLE
        New-DattoEDRAgentDetailsCsv -Data @{} -WhatIf

        Shows the POST request to the /api/AgentDetails/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/AgentDetails/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentDetail/New-DattoEDRAgentDetailsCsv.html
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

        $ResourceUri = "/api/AgentDetails/csv"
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
