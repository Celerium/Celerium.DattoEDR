function Get-DattoEDRAgentsRules {
<#
    .SYNOPSIS
        retrieves rules for agent

    .DESCRIPTION
        The Get-DattoEDRAgentsRules cmdlet invokes the GET method of the /api/Agents/rules endpoint (retrieves rules for agent)

    .PARAMETER Local
        local field

    .EXAMPLE
        Get-DattoEDRAgentsRules

        Returns the result of the /api/Agents/rules endpoint

    .NOTES
        Endpoint : GET /api/Agents/rules

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsRules.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [bool]$Local
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Agents/rules"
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
