function Get-DattoEDRPing {
<#
    .SYNOPSIS
        Calls the GET method of the /ping endpoint

    .DESCRIPTION
        The Get-DattoEDRPing cmdlet invokes the GET method of the /ping endpoint (Calls the /ping endpoint)

    .EXAMPLE
        Get-DattoEDRPing

        Returns the result of the /ping endpoint

    .NOTES
        Endpoint : GET /ping

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/System/Get-DattoEDRPing.html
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

        $ResourceUri = "/ping"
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
