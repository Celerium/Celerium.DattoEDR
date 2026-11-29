function New-DattoEDRPoliciesSetDefault {
<#
    .SYNOPSIS
        Sets a policy as default for given policy type

    .DESCRIPTION
        The New-DattoEDRPoliciesSetDefault cmdlet invokes the POST method of the /api/Policies/setDefault endpoint (Sets a policy as default for given policy type)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - isDefault (boolean) - True to set as default, false to remove default
        - policyId (string) - ID of policy that will be set as default

    .EXAMPLE
        New-DattoEDRPoliciesSetDefault -Data @{} -WhatIf

        Shows the POST request to the /api/Policies/setDefault endpoint without sending it

    .NOTES
        Endpoint : POST /api/Policies/setDefault

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Policy/New-DattoEDRPoliciesSetDefault.html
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

        $ResourceUri = "/api/Policies/setDefault"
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
