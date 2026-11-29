function New-DattoEDROrganizationsScan {
<#
    .SYNOPSIS
        Scan Organizations

    .DESCRIPTION
        The New-DattoEDROrganizationsScan cmdlet invokes the POST method of the /api/Organizations/scan endpoint (Scan Organizations)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        data and scan options

        Body properties:
        - agentCount (number)
        - alertCount (number)
        - createdOn (string)
        - data (object)
        - description (string)
        - desktopUiEnabled (boolean)
        - id (string)
        - locationCount (number)
        - name (string)
        - tenantId (string)

    .EXAMPLE
        New-DattoEDROrganizationsScan -Data @{} -WhatIf

        Shows the POST request to the /api/Organizations/scan endpoint without sending it

    .NOTES
        Endpoint : POST /api/Organizations/scan

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Organization/New-DattoEDROrganizationsScan.html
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

        $ResourceUri = "/api/Organizations/scan"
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
