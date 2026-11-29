function Get-DattoEDRAgentsPulsewayRemoteSessions {
<#
    .SYNOPSIS
        Get remote sessions for Pulseway agent

    .DESCRIPTION
        The Get-DattoEDRAgentsPulsewayRemoteSessions cmdlet invokes the GET method of the /api/Agents/{id}/pulsewayRemoteSessions endpoint (Get remote sessions for Pulseway agent)

    .PARAMETER Id
        Agent id

    .EXAMPLE
        Get-DattoEDRAgentsPulsewayRemoteSessions -Id '1234567890'

        Returns the result of the /api/Agents/{id}/pulsewayRemoteSessions endpoint

    .NOTES
        Endpoint : GET /api/Agents/{id}/pulsewayRemoteSessions

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsPulsewayRemoteSessions.html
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

        $ResourceUri = "/api/Agents/$([System.Uri]::EscapeDataString($Id))/pulsewayRemoteSessions"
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
