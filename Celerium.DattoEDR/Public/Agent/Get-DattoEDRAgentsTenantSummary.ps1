function Get-DattoEDRAgentsTenantSummary {
<#
    .SYNOPSIS
        Returns tenant summary records in an array

    .DESCRIPTION
        The Get-DattoEDRAgentsTenantSummary cmdlet invokes the GET method of the /api/Agents/tenantSummary endpoint (Returns tenant summary records in an array)

    .EXAMPLE
        Get-DattoEDRAgentsTenantSummary

        Returns the result of the /api/Agents/tenantSummary endpoint

    .NOTES
        Endpoint : GET /api/Agents/tenantSummary

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsTenantSummary.html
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

        $ResourceUri = "/api/Agents/tenantSummary"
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
