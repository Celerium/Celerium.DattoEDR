function New-DattoEDRPersonalAccessTokensCountFilteredByUserEmail {
<#
    .SYNOPSIS
        Calls the POST method of the /api/PersonalAccessTokens/CountFilteredByUserEmail endpoint

    .DESCRIPTION
        The New-DattoEDRPersonalAccessTokensCountFilteredByUserEmail cmdlet invokes the POST method of the /api/PersonalAccessTokens/CountFilteredByUserEmail endpoint (Calls the /api/PersonalAccessTokens/CountFilteredByUserEmail endpoint)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - created (string)
        - id (string)
        - method (string)
        - name (string)
        - route (string)
        - ttl (number)
        - type (string)
        - userId (string)

    .EXAMPLE
        New-DattoEDRPersonalAccessTokensCountFilteredByUserEmail -Data @{} -WhatIf

        Shows the POST request to the /api/PersonalAccessTokens/CountFilteredByUserEmail endpoint without sending it

    .NOTES
        Endpoint : POST /api/PersonalAccessTokens/CountFilteredByUserEmail

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PersonalAccessToken/New-DattoEDRPersonalAccessTokensCountFilteredByUserEmail.html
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

        $ResourceUri = "/api/PersonalAccessTokens/CountFilteredByUserEmail"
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
