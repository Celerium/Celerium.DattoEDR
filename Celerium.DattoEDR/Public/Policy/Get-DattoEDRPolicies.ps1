function Get-DattoEDRPolicies {
<#
    .SYNOPSIS
        Calls the GET method of the /api/Policies endpoint / Calls the GET method of the /api/Policies/{id} endpoint

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRPolicies cmdlet invokes the GET method of the /api/Policies endpoint (Calls the /api/Policies endpoint)

        Parameter set [ ById ] - The Get-DattoEDRPolicies cmdlet invokes the GET method of the /api/Policies/{id} endpoint (Calls the /api/Policies/{id} endpoint)

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Id
        Defines the id value

    .EXAMPLE
        Get-DattoEDRPolicies

        Returns the result of the /api/Policies endpoint

    .EXAMPLE
        Get-DattoEDRPolicies -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/Policies endpoint

    .EXAMPLE
        Get-DattoEDRPolicies -Id '1234567890'

        Returns the result of the /api/Policies/{id} endpoint

    .NOTES
        Endpoint : GET /api/Policies
        Endpoint : GET /api/Policies/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Policy/Get-DattoEDRPolicies.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRPoliciesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [object]$Filter
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/api/Policies/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'
            }
            default {
                $ResourceUri = "/api/Policies"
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
