function Get-DattoEDRAdaToken {
<#
    .SYNOPSIS
        Issues a signed JWT for the Ada chatbot sensitiveMetaFields

    .DESCRIPTION
        The Get-DattoEDRAdaToken cmdlet invokes the GET method of the /api/Ada/token endpoint (Issues a signed JWT for the Ada chatbot sensitiveMetaFields)

    .EXAMPLE
        Get-DattoEDRAdaToken

        Returns the result of the /api/Ada/token endpoint

    .NOTES
        Endpoint : GET /api/Ada/token

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Ada/Get-DattoEDRAdaToken.html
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

        $ResourceUri = "/api/Ada/token"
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
