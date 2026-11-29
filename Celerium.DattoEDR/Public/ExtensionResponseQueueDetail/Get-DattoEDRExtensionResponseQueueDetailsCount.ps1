function Get-DattoEDRExtensionResponseQueueDetailsCount {
<#
    .SYNOPSIS
        Count instances of the model matched by where from the data source

    .DESCRIPTION
        The Get-DattoEDRExtensionResponseQueueDetailsCount cmdlet invokes the GET method of the /api/ExtensionResponseQueueDetails/count endpoint (Count instances of the model matched by where from the data source)

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRExtensionResponseQueueDetailsCount

        Returns the result of the /api/ExtensionResponseQueueDetails/count endpoint

    .NOTES
        Endpoint : GET /api/ExtensionResponseQueueDetails/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponseQueueDetail/Get-DattoEDRExtensionResponseQueueDetailsCount.html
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

        $ResourceUri = "/api/ExtensionResponseQueueDetails/count"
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
