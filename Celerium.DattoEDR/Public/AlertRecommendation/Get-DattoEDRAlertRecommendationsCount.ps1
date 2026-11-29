function Get-DattoEDRAlertRecommendationsCount {
<#
    .SYNOPSIS
        Count instances of the model matched by where from the data source

    .DESCRIPTION
        The Get-DattoEDRAlertRecommendationsCount cmdlet invokes the GET method of the /api/AlertRecommendations/count endpoint (Count instances of the model matched by where from the data source)

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRAlertRecommendationsCount

        Returns the result of the /api/AlertRecommendations/count endpoint

    .NOTES
        Endpoint : GET /api/AlertRecommendations/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertRecommendation/Get-DattoEDRAlertRecommendationsCount.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/AlertRecommendations/count"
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
