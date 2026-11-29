function Set-DattoEDRExtensionVersionsResultsById {
<#
    .SYNOPSIS
        Update a related item by id for results

    .DESCRIPTION
        The Set-DattoEDRExtensionVersionsResultsById cmdlet invokes the PUT method of the /api/ExtensionVersions/{id}/results/{fk} endpoint (Update a related item by id for results)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        ExtensionVersion id

    .PARAMETER Fk
        Foreign key for results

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
        Set-DattoEDRExtensionVersionsResultsById -Id '1234567890' -Fk '1234567890' -Data @{} -WhatIf

        Shows the PUT request to the /api/ExtensionVersions/{id}/results/{fk} endpoint without sending it

    .NOTES
        Endpoint : PUT /api/ExtensionVersions/{id}/results/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionVersion/Set-DattoEDRExtensionVersionsResultsById.html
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

        $ResourceUri = "/api/ExtensionVersions/$([System.Uri]::EscapeDataString($Id))/results/$([System.Uri]::EscapeDataString($Fk))"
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
