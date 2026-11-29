function New-DattoEDRExtensionResponseQueuesCsv {
<#
    .SYNOPSIS
        Downloads CSV data for the specified filter

    .DESCRIPTION
        The New-DattoEDRExtensionResponseQueuesCsv cmdlet invokes the POST method of the /api/ExtensionResponseQueues/csv endpoint (Downloads CSV data for the specified filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - agentId (string)
        - alertId (string)
        - createdOn (string)
        - data (object)
        - endedOn (string)
        - extensionId (string)
        - id (string)
        - startedOn (string)
        - status (string)
        - success (boolean)
        - userId (string)

    .EXAMPLE
        New-DattoEDRExtensionResponseQueuesCsv -Data @{} -WhatIf

        Shows the POST request to the /api/ExtensionResponseQueues/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/ExtensionResponseQueues/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponseQueue/New-DattoEDRExtensionResponseQueuesCsv.html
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

        $ResourceUri = "/api/ExtensionResponseQueues/csv"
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
