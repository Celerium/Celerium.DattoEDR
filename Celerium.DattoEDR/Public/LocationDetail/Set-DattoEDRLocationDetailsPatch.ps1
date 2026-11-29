function Set-DattoEDRLocationDetailsPatch {
<#
    .SYNOPSIS
        Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

    .DESCRIPTION
        Parameter set [ List ] - The Set-DattoEDRLocationDetailsPatch cmdlet invokes the PATCH method of the /api/LocationDetails endpoint (Patch an existing model instance or insert a new one into the data source)

        Parameter set [ ById ] - The Set-DattoEDRLocationDetailsPatch cmdlet invokes the PATCH method of the /api/LocationDetails/{id} endpoint (Patch attributes for a model instance and persist it into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

        Body properties:
        - accessibleAddressCount (number)
        - activeAgentCount (number)
        - agentCount (number)
        - alertCount (number)
        - avPolicyActive (boolean)
        - avPolicyId (string)
        - avPolicyName (string)
        - createdOn (string)
        - data (object)
        - defenderPolicyActive (boolean)
        - defenderPolicyId (string)
        - defenderPolicyName (string)
        - deleted (boolean)
        - description (string)
        - edrPolicyActive (boolean)
        - edrPolicyId (string)
        - edrPolicyName (string)
        - id (string)
        - lastScannedOn (string)
        - name (string)
        - organizationId (string)
        - organizationName (string)
        - ransomwarePolicyActive (boolean)
        - ransomwarePolicyId (string)
        - ransomwarePolicyName (string)
        - reachableAddressCount (number)
        - responsePolicyActive (boolean)
        - responsePolicyId (string)
        - responsePolicyName (string)
        - syncStatus (boolean)

    .PARAMETER Id
        LocationDetail id

    .EXAMPLE
        Set-DattoEDRLocationDetailsPatch -Data @{} -WhatIf

        Shows the PATCH request to the /api/LocationDetails endpoint without sending it

    .EXAMPLE
        Set-DattoEDRLocationDetailsPatch -Id '1234567890' -Data @{} -WhatIf

        Shows the PATCH request to the /api/LocationDetails/{id} endpoint without sending it

    .NOTES
        Endpoint : PATCH /api/LocationDetails
        Endpoint : PATCH /api/LocationDetails/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/LocationDetail/Set-DattoEDRLocationDetailsPatch.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-DattoEDRLocationDetailsByIdPatch')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, ParameterSetName = 'List')]
        [Parameter(Mandatory = $true, ParameterSetName = 'ById')]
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

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/api/LocationDetails/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
            default {
                $ResourceUri = "/api/LocationDetails"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
        }

        $InvokeParams = @{
            Method      = 'PATCH'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PATCH)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
