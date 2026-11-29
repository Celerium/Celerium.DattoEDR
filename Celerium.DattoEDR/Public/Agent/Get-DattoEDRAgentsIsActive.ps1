function Get-DattoEDRAgentsIsActive {
<#
    .SYNOPSIS
        Check if agent is alive

    .DESCRIPTION
        The Get-DattoEDRAgentsIsActive cmdlet invokes the GET method of the /api/Agents/{id}/isActive endpoint (Check if agent is alive)

    .PARAMETER Id
        Agent id

    .EXAMPLE
        Get-DattoEDRAgentsIsActive -Id '1234567890'

        Returns the result of the /api/Agents/{id}/isActive endpoint

    .NOTES
        Endpoint : GET /api/Agents/{id}/isActive

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsIsActive.html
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

        $ResourceUri = "/api/Agents/$([System.Uri]::EscapeDataString($Id))/isActive"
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
