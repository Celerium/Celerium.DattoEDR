function New-DattoEDRAuthenticationEnableLoginWithK1 {
<#
    .SYNOPSIS
        enables login with itc

    .DESCRIPTION
        The New-DattoEDRAuthenticationEnableLoginWithK1 cmdlet invokes the POST method of the /api/Authentication/enableLoginWithK1 endpoint (enables login with itc)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        New-DattoEDRAuthenticationEnableLoginWithK1 -WhatIf

        Shows the POST request to the /api/Authentication/enableLoginWithK1 endpoint without sending it

    .NOTES
        Endpoint : POST /api/Authentication/enableLoginWithK1

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Authentication/New-DattoEDRAuthenticationEnableLoginWithK1.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (

    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Authentication/enableLoginWithK1"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
