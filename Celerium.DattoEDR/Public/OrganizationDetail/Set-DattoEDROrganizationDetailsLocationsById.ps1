function Set-DattoEDROrganizationDetailsLocationsById {
<#
    .SYNOPSIS
        Update a related item by id for locations

    .DESCRIPTION
        The Set-DattoEDROrganizationDetailsLocationsById cmdlet invokes the PUT method of the /api/OrganizationDetails/{id}/locations/{fk} endpoint (Update a related item by id for locations)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        OrganizationDetail id

    .PARAMETER Fk
        Foreign key for locations

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - accessibleAddressCount (number)
        - activeAgentCount (number)
        - agentCount (number)
        - alertCount (number)
        - createdOn (string)
        - data (object)
        - deleted (boolean)
        - description (string)
        - id (string)
        - lastScannedOn (string)
        - name (string)
        - organizationId (string)
        - reachableAddressCount (number)
        - totalAddressCount (number)

    .EXAMPLE
        Set-DattoEDROrganizationDetailsLocationsById -Id '1234567890' -Fk '1234567890' -Data @{} -WhatIf

        Shows the PUT request to the /api/OrganizationDetails/{id}/locations/{fk} endpoint without sending it

    .NOTES
        Endpoint : PUT /api/OrganizationDetails/{id}/locations/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/OrganizationDetail/Set-DattoEDROrganizationDetailsLocationsById.html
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

        $ResourceUri = "/api/OrganizationDetails/$([System.Uri]::EscapeDataString($Id))/locations/$([System.Uri]::EscapeDataString($Fk))"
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
