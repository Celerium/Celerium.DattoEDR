function New-DattoEDRUsersResetPassword {
<#
    .SYNOPSIS
        Reset user's password via a password-reset token

    .DESCRIPTION
        The New-DattoEDRUsersResetPassword cmdlet invokes the POST method of the /api/users/reset-password endpoint (Reset user's password via a password-reset token)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - newPassword (string)

    .EXAMPLE
        New-DattoEDRUsersResetPassword -Data @{} -WhatIf

        Shows the POST request to the /api/users/reset-password endpoint without sending it

    .NOTES
        Endpoint : POST /api/users/reset-password

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/New-DattoEDRUsersResetPassword.html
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

        $ResourceUri = "/api/users/reset-password"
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
