function New-DattoEDRUsersDownloadToken {
<#
    .SYNOPSIS
        Issues a token for this user that can be used for exporting data

    .DESCRIPTION
        The New-DattoEDRUsersDownloadToken cmdlet invokes the POST method of the /api/users/{id}/downloadToken endpoint (Issues a token for this user that can be used for exporting data)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        UserIdentity id

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        required route and allowed method

        Body properties:
        - challenges (string)
        - created (string)
        - credentials (string)
        - deleted (boolean)
        - email (string)
        - emailVerified (boolean)
        - enabled (boolean)
        - excludeK1Enforcement (boolean)
        - id (string)
        - lastLogin (string)
        - lastupdated (string)
        - metadata (object)
        - oAuthId (string)
        - realm (string)
        - status (string)
        - username (string)
        - verificationtoken (string)

    .EXAMPLE
        New-DattoEDRUsersDownloadToken -Id '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/users/{id}/downloadToken endpoint without sending it

    .NOTES
        Endpoint : POST /api/users/{id}/downloadToken

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/New-DattoEDRUsersDownloadToken.html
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

        $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/downloadToken"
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
