function Get-DattoEDRUsersConfirm {
<#
    .SYNOPSIS
        Confirm a user registration with identity verification token

    .DESCRIPTION
        The Get-DattoEDRUsersConfirm cmdlet invokes the GET method of the /api/users/confirm endpoint (Confirm a user registration with identity verification token)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Token
        Defines the token value

    .PARAMETER Uid
        Defines the uid value

    .PARAMETER Redirect
        Defines the redirect value

    .EXAMPLE
        Get-DattoEDRUsersConfirm -Token 'Example' -Uid '1234567890' -WhatIf

        Shows the GET request to the /api/users/confirm endpoint without sending it

    .NOTES
        Endpoint : GET /api/users/confirm

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Get-DattoEDRUsersConfirm.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Token,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Uid,

        [Parameter(Mandatory = $false)]
        [string]$Redirect
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/users/confirm"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Destructive = $true
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (GET)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
