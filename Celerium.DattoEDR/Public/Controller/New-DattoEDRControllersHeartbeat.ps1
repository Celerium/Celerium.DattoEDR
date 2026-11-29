function New-DattoEDRControllersHeartbeat {
<#
    .SYNOPSIS
        Submit host updates and retrieve a job (if available)

    .DESCRIPTION
        The New-DattoEDRControllersHeartbeat cmdlet invokes the POST method of the /api/Controllers/heartbeat endpoint (Submit host updates and retrieve a job (if available))

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - active (boolean)
        - authorized (boolean)
        - createdOn (string)
        - heartbeat (string)
        - hostname (string)
        - id (string)
        - ip (string)
        - ipstring (string)
        - name (string)
        - os (string)

    .EXAMPLE
        New-DattoEDRControllersHeartbeat -Data @{} -WhatIf

        Shows the POST request to the /api/Controllers/heartbeat endpoint without sending it

    .NOTES
        Endpoint : POST /api/Controllers/heartbeat

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Controller/New-DattoEDRControllersHeartbeat.html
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

        $ResourceUri = "/api/Controllers/heartbeat"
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
