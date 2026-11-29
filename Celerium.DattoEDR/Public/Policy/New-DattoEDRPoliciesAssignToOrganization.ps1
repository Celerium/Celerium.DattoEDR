function New-DattoEDRPoliciesAssignToOrganization {
<#
    .SYNOPSIS
        assigns a policy to an organization

    .DESCRIPTION
        The New-DattoEDRPoliciesAssignToOrganization cmdlet invokes the POST method of the /api/Policies/assignToOrganization endpoint (assigns a policy to an organization)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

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
        New-DattoEDRPoliciesAssignToOrganization -Data @{} -WhatIf

        Shows the POST request to the /api/Policies/assignToOrganization endpoint without sending it

    .NOTES
        Endpoint : POST /api/Policies/assignToOrganization

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Policy/New-DattoEDRPoliciesAssignToOrganization.html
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

        $ResourceUri = "/api/Policies/assignToOrganization"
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
