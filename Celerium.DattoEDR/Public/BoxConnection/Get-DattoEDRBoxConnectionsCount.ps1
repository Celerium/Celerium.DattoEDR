function Get-DattoEDRBoxConnectionsCount {
<#
    .SYNOPSIS
        Count instances of the model matched by where from the data source

    .DESCRIPTION
        The Get-DattoEDRBoxConnectionsCount cmdlet invokes the GET method of the /api/BoxConnections/count endpoint (Count instances of the model matched by where from the data source)

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRBoxConnectionsCount

        Returns the result of the /api/BoxConnections/count endpoint

    .NOTES
        Endpoint : GET /api/BoxConnections/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxConnection/Get-DattoEDRBoxConnectionsCount.html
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

        $ResourceUri = "/api/BoxConnections/count"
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
