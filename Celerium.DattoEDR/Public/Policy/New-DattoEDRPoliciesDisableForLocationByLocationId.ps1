function New-DattoEDRPoliciesDisableForLocationByLocationId {
<#
    .SYNOPSIS
        disables a policy for a location

    .DESCRIPTION
        The New-DattoEDRPoliciesDisableForLocationByLocationId cmdlet invokes the POST method of the /api/Policies/disableForLocation/{locationId} endpoint (disables a policy for a location)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER LocationId
        Location ID

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - active (boolean)
        - createdOn (string)
        - data (object)
        - description (string)
        - disabled (boolean)
        - hash (string)
        - id (string)
        - isDefault (boolean)
        - name (string)
        - type (string)
        - updatedOn (string)

    .EXAMPLE
        New-DattoEDRPoliciesDisableForLocationByLocationId -LocationId '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/Policies/disableForLocation/{locationId} endpoint without sending it

    .NOTES
        Endpoint : POST /api/Policies/disableForLocation/{locationId}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Policy/New-DattoEDRPoliciesDisableForLocationByLocationId.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('Id')]
        [ValidateNotNullOrEmpty()]
        [string]$LocationId,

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

        $ResourceUri = "/api/Policies/disableForLocation/$([System.Uri]::EscapeDataString($LocationId))"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'LocationId', 'Data'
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
