function Get-DattoEDRAlertsRollbackUi {
<#
    .SYNOPSIS
        Returns server-computed rollback UI state for a ransomware alert

    .DESCRIPTION
        The Get-DattoEDRAlertsRollbackUi cmdlet invokes the GET method of the /api/Alerts/{id}/rollback-ui endpoint (Returns server-computed rollback UI state for a ransomware alert)

    .PARAMETER Id
        Defines the id value

    .EXAMPLE
        Get-DattoEDRAlertsRollbackUi -Id '1234567890'

        Returns the result of the /api/Alerts/{id}/rollback-ui endpoint

    .NOTES
        Endpoint : GET /api/Alerts/{id}/rollback-ui

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Alert/Get-DattoEDRAlertsRollbackUi.html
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

        $ResourceUri = "/api/Alerts/$([System.Uri]::EscapeDataString($Id))/rollback-ui"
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
