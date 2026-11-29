function Set-DattoEDRLocationDetailsAgentsById {
<#
    .SYNOPSIS
        Update a related item by id for agents

    .DESCRIPTION
        The Set-DattoEDRLocationDetailsAgentsById cmdlet invokes the PUT method of the /api/LocationDetails/{id}/agents/{fk} endpoint (Update a related item by id for agents)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        LocationDetail id

    .PARAMETER Fk
        Foreign key for agents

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
        Set-DattoEDRLocationDetailsAgentsById -Id '1234567890' -Fk '1234567890' -Data @{} -WhatIf

        Shows the PUT request to the /api/LocationDetails/{id}/agents/{fk} endpoint without sending it

    .NOTES
        Endpoint : PUT /api/LocationDetails/{id}/agents/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/LocationDetail/Set-DattoEDRLocationDetailsAgentsById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Fk,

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

        $ResourceUri = "/api/LocationDetails/$([System.Uri]::EscapeDataString($Id))/agents/$([System.Uri]::EscapeDataString($Fk))"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
