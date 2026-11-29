function Get-DattoEDRRules {
<#
    .SYNOPSIS
        Calls the GET method of the /api/Rules endpoint / Calls the GET method of the /api/Rules/{id} endpoint

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRRules cmdlet invokes the GET method of the /api/Rules endpoint (Calls the /api/Rules endpoint)

        Parameter set [ ById ] - The Get-DattoEDRRules cmdlet invokes the GET method of the /api/Rules/{id} endpoint (Calls the /api/Rules/{id} endpoint)

    .PARAMETER Id
        Rule id

    .EXAMPLE
        Get-DattoEDRRules

        Returns the result of the /api/Rules endpoint

    .EXAMPLE
        Get-DattoEDRRules -Id '1234567890'

        Returns the result of the /api/Rules/{id} endpoint

    .NOTES
        Endpoint : GET /api/Rules
        Endpoint : GET /api/Rules/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Rule/Get-DattoEDRRules.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRRulesById')]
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
                $ResourceUri = "/api/Rules/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'
            }
            default {
                $ResourceUri = "/api/Rules"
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
