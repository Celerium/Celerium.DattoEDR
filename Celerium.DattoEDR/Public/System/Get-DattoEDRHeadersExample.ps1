function Get-DattoEDRHeadersExample {
<#
    .SYNOPSIS
        Calls the GET method of the /api/headers/example endpoint

    .DESCRIPTION
        The Get-DattoEDRHeadersExample cmdlet invokes the GET method of the /api/headers/example endpoint (Calls the /api/headers/example endpoint)

    .EXAMPLE
        Get-DattoEDRHeadersExample

        Returns the result of the /api/headers/example endpoint

    .NOTES
        Endpoint : GET /api/headers/example

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/System/Get-DattoEDRHeadersExample.html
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

        $ResourceUri = "/api/headers/example"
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
