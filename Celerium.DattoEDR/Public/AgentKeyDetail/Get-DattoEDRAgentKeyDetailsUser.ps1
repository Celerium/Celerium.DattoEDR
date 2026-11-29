function Get-DattoEDRAgentKeyDetailsUser {
<#
    .SYNOPSIS
        Fetches belongsTo relation user

    .DESCRIPTION
        The Get-DattoEDRAgentKeyDetailsUser cmdlet invokes the GET method of the /api/AgentKeyDetails/{id}/user endpoint (Fetches belongsTo relation user)

    .PARAMETER Id
        AgentKeyDetail id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRAgentKeyDetailsUser -Id '1234567890'

        Returns the result of the /api/AgentKeyDetails/{id}/user endpoint

    .NOTES
        Endpoint : GET /api/AgentKeyDetails/{id}/user

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentKeyDetail/Get-DattoEDRAgentKeyDetailsUser.html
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

        $ResourceUri = "/api/AgentKeyDetails/$([System.Uri]::EscapeDataString($Id))/user"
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
