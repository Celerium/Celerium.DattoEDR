function New-DattoEDRExtensionVersionsResults {
<#
    .SYNOPSIS
        Creates a new instance in results of this model

    .DESCRIPTION
        The New-DattoEDRExtensionVersionsResults cmdlet invokes the POST method of the /api/ExtensionVersions/{id}/results endpoint (Creates a new instance in results of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        ExtensionVersion id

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
        New-DattoEDRExtensionVersionsResults -Id '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/ExtensionVersions/{id}/results endpoint without sending it

    .NOTES
        Endpoint : POST /api/ExtensionVersions/{id}/results

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionVersion/New-DattoEDRExtensionVersionsResults.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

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

        $ResourceUri = "/api/ExtensionVersions/$([System.Uri]::EscapeDataString($Id))/results"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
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
