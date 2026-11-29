function Get-DattoEDRAgentsPolicies {
<#
    .SYNOPSIS
        retrieves policies for agent

    .DESCRIPTION
        The Get-DattoEDRAgentsPolicies cmdlet invokes the GET method of the /api/Agents/policies endpoint (retrieves policies for agent)

    .EXAMPLE
        Get-DattoEDRAgentsPolicies

        Returns the result of the /api/Agents/policies endpoint

    .NOTES
        Endpoint : GET /api/Agents/policies

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsPolicies.html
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

        $ResourceUri = "/api/Agents/policies"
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
