function Get-DattoEDRAgentsScanHistory {
<#
    .SYNOPSIS
        Returns scan history records in an array

    .DESCRIPTION
        The Get-DattoEDRAgentsScanHistory cmdlet invokes the GET method of the /api/Agents/scanHistory endpoint (Returns scan history records in an array)

    .EXAMPLE
        Get-DattoEDRAgentsScanHistory

        Returns the result of the /api/Agents/scanHistory endpoint

    .NOTES
        Endpoint : GET /api/Agents/scanHistory

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsScanHistory.html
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

        $ResourceUri = "/api/Agents/scanHistory"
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
