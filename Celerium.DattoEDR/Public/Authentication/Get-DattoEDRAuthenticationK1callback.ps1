function Get-DattoEDRAuthenticationK1callback {
<#
    .SYNOPSIS
        K1 OAuth callback endpoint

    .DESCRIPTION
        The Get-DattoEDRAuthenticationK1callback cmdlet invokes the GET method of the /api/Authentication/k1callback endpoint (K1 OAuth callback endpoint)

    .PARAMETER Code
        Defines the code value

    .PARAMETER State
        Defines the state value

    .EXAMPLE
        Get-DattoEDRAuthenticationK1callback -Code 'Example' -State 'Example'

        Returns the result of the /api/Authentication/k1callback endpoint

    .NOTES
        Endpoint : GET /api/Authentication/k1callback

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Authentication/Get-DattoEDRAuthenticationK1callback.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Code,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$State
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Authentication/k1callback"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-DattoEDRRequest @InvokeParams

    }

    end {}

}
