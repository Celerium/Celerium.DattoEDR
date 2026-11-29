function Get-DattoEDRAlertSources {
<#
    .SYNOPSIS
        Fetches alert source list

    .DESCRIPTION
        The Get-DattoEDRAlertSources cmdlet invokes the GET method of the /api/alertSources endpoint (Fetches alert source list)

    .EXAMPLE
        Get-DattoEDRAlertSources

        Returns the result of the /api/alertSources endpoint

    .NOTES
        Endpoint : GET /api/alertSources

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertSource/Get-DattoEDRAlertSources.html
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

        $ResourceUri = "/api/alertSources"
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
