function Get-DattoEDRAgentsExport {
<#
    .SYNOPSIS
        Export device list

    .DESCRIPTION
        The Get-DattoEDRAgentsExport cmdlet invokes the GET method of the /api/Agents/export endpoint (Export device list)

    .PARAMETER Filter
        Defines the filter value

    .EXAMPLE
        Get-DattoEDRAgentsExport

        Returns the result of the /api/Agents/export endpoint

    .EXAMPLE
        Get-DattoEDRAgentsExport -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/Agents/export endpoint

    .NOTES
        Endpoint : GET /api/Agents/export

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsExport.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$Filter
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Agents/export"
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
