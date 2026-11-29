function Get-DattoEDRFileRepsCount {
<#
    .SYNOPSIS
        Count instances of the model matched by where from the data source

    .DESCRIPTION
        The Get-DattoEDRFileRepsCount cmdlet invokes the GET method of the /api/FileReps/count endpoint (Count instances of the model matched by where from the data source)

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRFileRepsCount

        Returns the result of the /api/FileReps/count endpoint

    .NOTES
        Endpoint : GET /api/FileReps/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/FileRep/Get-DattoEDRFileRepsCount.html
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

        $ResourceUri = "/api/FileReps/count"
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
