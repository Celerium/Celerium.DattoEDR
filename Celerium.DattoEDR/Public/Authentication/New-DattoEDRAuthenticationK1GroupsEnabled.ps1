function New-DattoEDRAuthenticationK1GroupsEnabled {
<#
    .SYNOPSIS
        Calls the POST method of the /api/Authentication/k1GroupsEnabled endpoint

    .DESCRIPTION
        The New-DattoEDRAuthenticationK1GroupsEnabled cmdlet invokes the POST method of the /api/Authentication/k1GroupsEnabled endpoint (Calls the /api/Authentication/k1GroupsEnabled endpoint)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        required route and allowed method

        Body properties:
        - id (number)

    .EXAMPLE
        New-DattoEDRAuthenticationK1GroupsEnabled -Data @{} -WhatIf

        Shows the POST request to the /api/Authentication/k1GroupsEnabled endpoint without sending it

    .NOTES
        Endpoint : POST /api/Authentication/k1GroupsEnabled

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Authentication/New-DattoEDRAuthenticationK1GroupsEnabled.html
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

        $ResourceUri = "/api/Authentication/k1GroupsEnabled"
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
