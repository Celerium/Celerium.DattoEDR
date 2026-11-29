function Get-DattoEDRAgentsAmsiKeywords {
<#
    .SYNOPSIS
        retrieves AMSI keywords for agent

    .DESCRIPTION
        The Get-DattoEDRAgentsAmsiKeywords cmdlet invokes the GET method of the /api/Agents/amsiKeywords endpoint (retrieves AMSI keywords for agent)

    .EXAMPLE
        Get-DattoEDRAgentsAmsiKeywords

        Returns the result of the /api/Agents/amsiKeywords endpoint

    .NOTES
        Endpoint : GET /api/Agents/amsiKeywords

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsAmsiKeywords.html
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

        $ResourceUri = "/api/Agents/amsiKeywords"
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
