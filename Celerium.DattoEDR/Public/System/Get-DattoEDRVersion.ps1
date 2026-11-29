function Get-DattoEDRVersion {
<#
    .SYNOPSIS
        Calls the GET method of the /api/version endpoint

    .DESCRIPTION
        The Get-DattoEDRVersion cmdlet invokes the GET method of the /api/version endpoint (Calls the /api/version endpoint)

    .EXAMPLE
        Get-DattoEDRVersion

        Returns the result of the /api/version endpoint

    .NOTES
        Endpoint : GET /api/version

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/System/Get-DattoEDRVersion.html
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

        $ResourceUri = "/api/version"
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
