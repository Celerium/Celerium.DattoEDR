function Get-DattoEDRVsaConfigurationServerUrl {
<#
    .SYNOPSIS
        Fetches VSA server domain

    .DESCRIPTION
        The Get-DattoEDRVsaConfigurationServerUrl cmdlet invokes the GET method of the /api/VsaConfiguration/serverUrl endpoint (Fetches VSA server domain)

    .EXAMPLE
        Get-DattoEDRVsaConfigurationServerUrl

        Returns the result of the /api/VsaConfiguration/serverUrl endpoint

    .NOTES
        Endpoint : GET /api/VsaConfiguration/serverUrl

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/VsaConfiguration/Get-DattoEDRVsaConfigurationServerUrl.html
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

        $ResourceUri = "/api/VsaConfiguration/serverUrl"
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
