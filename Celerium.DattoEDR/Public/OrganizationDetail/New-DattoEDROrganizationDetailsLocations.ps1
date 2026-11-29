function New-DattoEDROrganizationDetailsLocations {
<#
    .SYNOPSIS
        Creates a new instance in locations of this model

    .DESCRIPTION
        The New-DattoEDROrganizationDetailsLocations cmdlet invokes the POST method of the /api/OrganizationDetails/{id}/locations endpoint (Creates a new instance in locations of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        OrganizationDetail id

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
        New-DattoEDROrganizationDetailsLocations -Id '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/OrganizationDetails/{id}/locations endpoint without sending it

    .NOTES
        Endpoint : POST /api/OrganizationDetails/{id}/locations

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/OrganizationDetail/New-DattoEDROrganizationDetailsLocations.html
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

        $ResourceUri = "/api/OrganizationDetails/$([System.Uri]::EscapeDataString($Id))/locations"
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
