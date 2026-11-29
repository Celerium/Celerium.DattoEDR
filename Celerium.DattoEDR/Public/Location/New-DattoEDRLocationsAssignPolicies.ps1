function New-DattoEDRLocationsAssignPolicies {
<#
    .SYNOPSIS
        Assigns one or more policies to locations specified by locationsFilter

    .DESCRIPTION
        The New-DattoEDRLocationsAssignPolicies cmdlet invokes the POST method of the /api/Locations/assignPolicies endpoint (Assigns one or more policies to locations specified by locationsFilter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - deviceGroupId (string)
        - locationsFilter (string)
        - policyIds (string)

    .EXAMPLE
        New-DattoEDRLocationsAssignPolicies -Data @{} -WhatIf

        Shows the POST request to the /api/Locations/assignPolicies endpoint without sending it

    .NOTES
        Endpoint : POST /api/Locations/assignPolicies

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Location/New-DattoEDRLocationsAssignPolicies.html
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

        $ResourceUri = "/api/Locations/assignPolicies"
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
