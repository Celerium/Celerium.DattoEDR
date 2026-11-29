function Get-DattoEDRAgentsAgentPolicies {
<#
    .SYNOPSIS
        retrieves policies for agent

    .DESCRIPTION
        The Get-DattoEDRAgentsAgentPolicies cmdlet invokes the GET method of the /api/Agents/{id}/getAgentPolicies endpoint (retrieves policies for agent)

    .PARAMETER Id
        agentId

    .EXAMPLE
        Get-DattoEDRAgentsAgentPolicies -Id '1234567890'

        Returns the result of the /api/Agents/{id}/getAgentPolicies endpoint

    .NOTES
        Endpoint : GET /api/Agents/{id}/getAgentPolicies

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsAgentPolicies.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Agents/$([System.Uri]::EscapeDataString($Id))/getAgentPolicies"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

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
