function Get-DattoEDRSuppressionRules {
<#
    .SYNOPSIS
        Calls the GET method of the /api/SuppressionRules endpoint / Calls the GET method of the /api/SuppressionRules/{id} endpoint

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRSuppressionRules cmdlet invokes the GET method of the /api/SuppressionRules endpoint (Calls the /api/SuppressionRules endpoint)

        Parameter set [ ById ] - The Get-DattoEDRSuppressionRules cmdlet invokes the GET method of the /api/SuppressionRules/{id} endpoint (Calls the /api/SuppressionRules/{id} endpoint)

    .PARAMETER Id
        SuppressionRule id

    .EXAMPLE
        Get-DattoEDRSuppressionRules

        Returns the result of the /api/SuppressionRules endpoint

    .EXAMPLE
        Get-DattoEDRSuppressionRules -Id '1234567890'

        Returns the result of the /api/SuppressionRules/{id} endpoint

    .NOTES
        Endpoint : GET /api/SuppressionRules
        Endpoint : GET /api/SuppressionRules/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRule/Get-DattoEDRSuppressionRules.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRSuppressionRulesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$Id
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/api/SuppressionRules/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'
            }
            default {
                $ResourceUri = "/api/SuppressionRules"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters
            }
        }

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
