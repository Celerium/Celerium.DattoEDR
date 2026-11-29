function Get-DattoEDRHeadersAuthorization {
<#
    .SYNOPSIS
        Calls the GET method of the /api/headers/authorization endpoint

    .DESCRIPTION
        The Get-DattoEDRHeadersAuthorization cmdlet invokes the GET method of the /api/headers/authorization endpoint (Calls the /api/headers/authorization endpoint)

    .EXAMPLE
        Get-DattoEDRHeadersAuthorization

        Returns the result of the /api/headers/authorization endpoint

    .NOTES
        Endpoint : GET /api/headers/authorization

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/System/Get-DattoEDRHeadersAuthorization.html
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

        $ResourceUri = "/api/headers/authorization"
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
