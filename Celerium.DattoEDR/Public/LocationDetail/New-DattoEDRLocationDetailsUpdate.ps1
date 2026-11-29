function New-DattoEDRLocationDetailsUpdate {
<#
    .SYNOPSIS
        Update instances of the model matched by {{where}} from the data source

    .DESCRIPTION
        The New-DattoEDRLocationDetailsUpdate cmdlet invokes the POST method of the /api/LocationDetails/update endpoint (Update instances of the model matched by {{where}} from the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        An object of model property name/value pairs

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

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDRLocationDetailsUpdate -Data @{} -WhatIf

        Shows the POST request to the /api/LocationDetails/update endpoint without sending it

    .NOTES
        Endpoint : POST /api/LocationDetails/update

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/LocationDetail/New-DattoEDRLocationDetailsUpdate.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/api/LocationDetails/update"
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
