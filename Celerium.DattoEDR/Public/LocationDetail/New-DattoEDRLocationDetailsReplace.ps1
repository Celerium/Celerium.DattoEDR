function New-DattoEDRLocationDetailsReplace {
<#
    .SYNOPSIS
        Replace attributes for a model instance and persist it into the data source

    .DESCRIPTION
        The New-DattoEDRLocationDetailsReplace cmdlet invokes the POST method of the /api/LocationDetails/{id}/replace endpoint (Replace attributes for a model instance and persist it into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Model id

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

    .EXAMPLE
        New-DattoEDRLocationDetailsReplace -Id '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/LocationDetails/{id}/replace endpoint without sending it

    .NOTES
        Endpoint : POST /api/LocationDetails/{id}/replace

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/LocationDetail/New-DattoEDRLocationDetailsReplace.html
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

        $ResourceUri = "/api/LocationDetails/$([System.Uri]::EscapeDataString($Id))/replace"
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
