function Get-DattoEDRAgentsSuppressions {
<#
    .SYNOPSIS
        retrieves suppressions for agent

    .DESCRIPTION
        The Get-DattoEDRAgentsSuppressions cmdlet invokes the GET method of the /api/Agents/suppressions endpoint (retrieves suppressions for agent)

    .EXAMPLE
        Get-DattoEDRAgentsSuppressions

        Returns the result of the /api/Agents/suppressions endpoint

    .NOTES
        Endpoint : GET /api/Agents/suppressions

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsSuppressions.html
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

        $ResourceUri = "/api/Agents/suppressions"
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
