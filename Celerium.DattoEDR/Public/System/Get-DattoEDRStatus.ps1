function Get-DattoEDRStatus {
<#
    .SYNOPSIS
        Calls the GET method of the /api/status endpoint

    .DESCRIPTION
        The Get-DattoEDRStatus cmdlet invokes the GET method of the /api/status endpoint (Calls the /api/status endpoint)

    .EXAMPLE
        Get-DattoEDRStatus

        Returns the result of the /api/status endpoint

    .NOTES
        Endpoint : GET /api/status

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/System/Get-DattoEDRStatus.html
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

        $ResourceUri = "/api/status"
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
