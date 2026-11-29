function New-DattoEDRAgentsUploadCompleted {
<#
    .SYNOPSIS
        Signals survey upload completed

    .DESCRIPTION
        The New-DattoEDRAgentsUploadCompleted cmdlet invokes the POST method of the /api/Agents/uploadCompleted endpoint (Signals survey upload completed)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - active (boolean)
        - authorized (boolean)
        - data (object)
        - dattoAvEnabled (boolean)
        - deviceGroupId (string)
        - deviceId (string)
        - deviceShortId (string)
        - dnsSecureEnabled (boolean)
        - dnsSecureLastEnabled (string)
        - eppData (object)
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
        - markedForUninstall (boolean)
        - markedForUpdate (boolean)
        - markedForUpdateOn (string)
        - metricsCollection (string)
        - monitoredJobFetched (string)
        - name (string)
        - os (string)
        - osLinux (boolean)
        - osOsx (boolean)

    .EXAMPLE
        New-DattoEDRAgentsUploadCompleted -Data @{} -WhatIf

        Shows the POST request to the /api/Agents/uploadCompleted endpoint without sending it

    .NOTES
        Endpoint : POST /api/Agents/uploadCompleted

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/New-DattoEDRAgentsUploadCompleted.html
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

        $ResourceUri = "/api/Agents/uploadCompleted"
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
