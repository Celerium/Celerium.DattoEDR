function Get-DattoEDRJobsQsizesByState {
<#
    .SYNOPSIS
        Gets job queue sizes by state

    .DESCRIPTION
        The Get-DattoEDRJobsQsizesByState cmdlet invokes the GET method of the /api/Jobs/qsizesByState endpoint (Gets job queue sizes by state)

    .EXAMPLE
        Get-DattoEDRJobsQsizesByState

        Returns the result of the /api/Jobs/qsizesByState endpoint

    .NOTES
        Endpoint : GET /api/Jobs/qsizesByState

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/System/Get-DattoEDRJobsQsizesByState.html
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

        $ResourceUri = "/api/Jobs/qsizesByState"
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
