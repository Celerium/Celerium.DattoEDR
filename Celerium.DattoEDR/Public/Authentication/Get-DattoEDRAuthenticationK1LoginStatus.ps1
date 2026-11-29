function Get-DattoEDRAuthenticationK1LoginStatus {
<#
    .SYNOPSIS
        returns true if login with itc is enabled

    .DESCRIPTION
        The Get-DattoEDRAuthenticationK1LoginStatus cmdlet invokes the GET method of the /api/Authentication/k1LoginStatus endpoint (returns true if login with itc is enabled)

    .EXAMPLE
        Get-DattoEDRAuthenticationK1LoginStatus

        Returns the result of the /api/Authentication/k1LoginStatus endpoint

    .NOTES
        Endpoint : GET /api/Authentication/k1LoginStatus

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Authentication/Get-DattoEDRAuthenticationK1LoginStatus.html
#>

    [CmdletBinding()]
    param (

    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Authentication/k1LoginStatus"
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
