function New-DattoEDRExtensionResultsCsv {
<#
    .SYNOPSIS
        Downloads CSV data for the specified filter

    .DESCRIPTION
        The New-DattoEDRExtensionResultsCsv cmdlet invokes the POST method of the /api/ExtensionResults/csv endpoint (Downloads CSV data for the specified filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - bae (boolean)
        - compromised (boolean)
        - createdOn (string)
        - endedOn (string)
        - extensionId (string)
        - extensionVersionId (string)
        - hostId (string)
        - hostScanId (string)
        - hostname (string)
        - id (string)
        - output (object)
        - outputString (string)
        - startedOn (string)
        - success (boolean)
        - threatStatus (string)

    .EXAMPLE
        New-DattoEDRExtensionResultsCsv -Data @{} -WhatIf

        Shows the POST request to the /api/ExtensionResults/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/ExtensionResults/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResult/New-DattoEDRExtensionResultsCsv.html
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

        $ResourceUri = "/api/ExtensionResults/csv"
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
