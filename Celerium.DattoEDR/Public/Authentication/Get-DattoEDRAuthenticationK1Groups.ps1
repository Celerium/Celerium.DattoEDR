function Get-DattoEDRAuthenticationK1Groups {
<#
    .SYNOPSIS
        returns k1 groups

    .DESCRIPTION
        The Get-DattoEDRAuthenticationK1Groups cmdlet invokes the GET method of the /api/Authentication/k1Groups endpoint (returns k1 groups)

    .EXAMPLE
        Get-DattoEDRAuthenticationK1Groups

        Returns the result of the /api/Authentication/k1Groups endpoint

    .NOTES
        Endpoint : GET /api/Authentication/k1Groups

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Authentication/Get-DattoEDRAuthenticationK1Groups.html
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

        $ResourceUri = "/api/Authentication/k1Groups"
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
