function Get-DattoEDRFileDwellTimesKpis {
<#
    .SYNOPSIS
        Fetches Dwell Time KPIs

    .DESCRIPTION
        The Get-DattoEDRFileDwellTimesKpis cmdlet invokes the GET method of the /api/FileDwellTimes/kpis endpoint (Fetches Dwell Time KPIs)

    .EXAMPLE
        Get-DattoEDRFileDwellTimesKpis

        Returns the result of the /api/FileDwellTimes/kpis endpoint

    .NOTES
        Endpoint : GET /api/FileDwellTimes/kpis

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/FileDwellTime/Get-DattoEDRFileDwellTimesKpis.html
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

        $ResourceUri = "/api/FileDwellTimes/kpis"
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
