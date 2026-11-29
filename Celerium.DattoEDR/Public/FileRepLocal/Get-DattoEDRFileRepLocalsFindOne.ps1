function Get-DattoEDRFileRepLocalsFindOne {
<#
    .SYNOPSIS
        Find first instance of the model matched by filter from the data source

    .DESCRIPTION
        The Get-DattoEDRFileRepLocalsFindOne cmdlet invokes the GET method of the /api/FileRepLocals/findOne endpoint (Find first instance of the model matched by filter from the data source)

    .PARAMETER Filter
        Filter defining fields, where, include, order, offset, and limit - must be a JSON-encoded string ('{"where":{"something":"value"}}'). See https://loopback.io/doc/en/lb3/Querying-data.html#using-stringified-json-in-rest-queries for more details.
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRFileRepLocalsFindOne

        Returns the result of the /api/FileRepLocals/findOne endpoint

    .EXAMPLE
        Get-DattoEDRFileRepLocalsFindOne -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/FileRepLocals/findOne endpoint

    .NOTES
        Endpoint : GET /api/FileRepLocals/findOne

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/FileRepLocal/Get-DattoEDRFileRepLocalsFindOne.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Filter
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/FileRepLocals/findOne"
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
