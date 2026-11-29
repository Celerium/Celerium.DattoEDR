function Get-DattoEDRAgentsVsaRemoteSessions {
<#
    .SYNOPSIS
        Get remote sessions for VSA agent

    .DESCRIPTION
        The Get-DattoEDRAgentsVsaRemoteSessions cmdlet invokes the GET method of the /api/Agents/{id}/vsaRemoteSessions endpoint (Get remote sessions for VSA agent)

    .PARAMETER Id
        Agent id

    .EXAMPLE
        Get-DattoEDRAgentsVsaRemoteSessions -Id '1234567890'

        Returns the result of the /api/Agents/{id}/vsaRemoteSessions endpoint

    .NOTES
        Endpoint : GET /api/Agents/{id}/vsaRemoteSessions

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsVsaRemoteSessions.html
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

        $ResourceUri = "/api/Agents/$([System.Uri]::EscapeDataString($Id))/vsaRemoteSessions"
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
