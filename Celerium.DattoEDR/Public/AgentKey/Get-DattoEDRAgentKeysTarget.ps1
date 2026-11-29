function Get-DattoEDRAgentKeysTarget {
<#
    .SYNOPSIS
        Fetches belongsTo relation target

    .DESCRIPTION
        The Get-DattoEDRAgentKeysTarget cmdlet invokes the GET method of the /api/AgentKeys/{id}/target endpoint (Fetches belongsTo relation target)

    .PARAMETER Id
        AgentKey id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRAgentKeysTarget -Id '1234567890'

        Returns the result of the /api/AgentKeys/{id}/target endpoint

    .NOTES
        Endpoint : GET /api/AgentKeys/{id}/target

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentKey/Get-DattoEDRAgentKeysTarget.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [bool]$Refresh
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/AgentKeys/$([System.Uri]::EscapeDataString($Id))/target"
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
