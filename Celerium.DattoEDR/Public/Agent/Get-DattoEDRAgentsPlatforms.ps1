function Get-DattoEDRAgentsPlatforms {
<#
    .SYNOPSIS
        List of agent platforms

    .DESCRIPTION
        The Get-DattoEDRAgentsPlatforms cmdlet invokes the GET method of the /api/Agents/platforms endpoint (List of agent platforms)

    .EXAMPLE
        Get-DattoEDRAgentsPlatforms

        Returns the result of the /api/Agents/platforms endpoint

    .NOTES
        Endpoint : GET /api/Agents/platforms

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsPlatforms.html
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

        $ResourceUri = "/api/Agents/platforms"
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
