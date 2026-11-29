function Set-DattoEDRUsersPersonalAccessTokensById {
<#
    .SYNOPSIS
        Update a related item by id for personalAccessTokens

    .DESCRIPTION
        The Set-DattoEDRUsersPersonalAccessTokensById cmdlet invokes the PUT method of the /api/users/{id}/personalAccessTokens/{fk} endpoint (Update a related item by id for personalAccessTokens)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        UserIdentity id

    .PARAMETER Fk
        Foreign key for personalAccessTokens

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
        Set-DattoEDRUsersPersonalAccessTokensById -Id '1234567890' -Fk '1234567890' -Data @{} -WhatIf

        Shows the PUT request to the /api/users/{id}/personalAccessTokens/{fk} endpoint without sending it

    .NOTES
        Endpoint : PUT /api/users/{id}/personalAccessTokens/{fk}

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Set-DattoEDRUsersPersonalAccessTokensById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Fk,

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

        $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/personalAccessTokens/$([System.Uri]::EscapeDataString($Fk))"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
