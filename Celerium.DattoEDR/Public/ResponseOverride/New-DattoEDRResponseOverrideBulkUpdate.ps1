function New-DattoEDRResponseOverrideBulkUpdate {
<#
    .SYNOPSIS
        Calls the POST method of the /api/ResponseOverride/bulk-update endpoint

    .DESCRIPTION
        The New-DattoEDRResponseOverrideBulkUpdate cmdlet invokes the POST method of the /api/ResponseOverride/bulk-update endpoint (Calls the /api/ResponseOverride/bulk-update endpoint)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - createdOn (string)
        - id (string)
        - isolateHost (boolean)
        - killProcess (boolean)
        - policyId (string)
        - quarantineFile (boolean)
        - ruleId (string)

    .EXAMPLE
        New-DattoEDRResponseOverrideBulkUpdate -Data @{} -WhatIf

        Shows the POST request to the /api/ResponseOverride/bulk-update endpoint without sending it

    .NOTES
        Endpoint : POST /api/ResponseOverride/bulk-update

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ResponseOverride/New-DattoEDRResponseOverrideBulkUpdate.html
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

        $ResourceUri = "/api/ResponseOverride/bulk-update"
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
