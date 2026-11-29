function Get-DattoEDRIntegrationsExists {
<#
    .SYNOPSIS
        Check whether a model instance exists in the data source

    .DESCRIPTION
        The Get-DattoEDRIntegrationsExists cmdlet invokes the GET method of the /api/Integrations/{id}/exists endpoint (Check whether a model instance exists in the data source)

    .PARAMETER Id
        Model id

    .EXAMPLE
        Get-DattoEDRIntegrationsExists -Id '1234567890'

        Returns the result of the /api/Integrations/{id}/exists endpoint

    .NOTES
        Endpoint : GET /api/Integrations/{id}/exists

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Integration/Get-DattoEDRIntegrationsExists.html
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

        $ResourceUri = "/api/Integrations/$([System.Uri]::EscapeDataString($Id))/exists"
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
