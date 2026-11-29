function New-DattoEDRPoliciesDisableForOrganizationByOrganizationId {
<#
    .SYNOPSIS
        disables a policy for a location

    .DESCRIPTION
        The New-DattoEDRPoliciesDisableForOrganizationByOrganizationId cmdlet invokes the POST method of the /api/Policies/disableForOrganization/{organizationId} endpoint (disables a policy for a location)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER OrganizationId
        Organization ID

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDRPoliciesDisableForOrganizationByOrganizationId -OrganizationId '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/Policies/disableForOrganization/{organizationId} endpoint without sending it

    .NOTES
        Endpoint : POST /api/Policies/disableForOrganization/{organizationId}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Policy/New-DattoEDRPoliciesDisableForOrganizationByOrganizationId.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('Id')]
        [ValidateNotNullOrEmpty()]
        [string]$OrganizationId,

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

        $ResourceUri = "/api/Policies/disableForOrganization/$([System.Uri]::EscapeDataString($OrganizationId))"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'OrganizationId', 'Data'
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
