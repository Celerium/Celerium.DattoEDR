function Get-DattoEDRExtensionGlobalVariables {
<#
    .SYNOPSIS
        Find all instances of global variables with value columns decrypted / Find a model instance by {{id}} from the data source

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRExtensionGlobalVariables cmdlet invokes the GET method of the /api/ExtensionGlobalVariables endpoint (Find all instances of global variables with value columns decrypted)

        Parameter set [ ById ] - The Get-DattoEDRExtensionGlobalVariables cmdlet invokes the GET method of the /api/ExtensionGlobalVariables/{id} endpoint (Find a model instance by {{id}} from the data source)

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER Id
        Model id

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRExtensionGlobalVariables

        Returns the result of the /api/ExtensionGlobalVariables endpoint

    .EXAMPLE
        Get-DattoEDRExtensionGlobalVariables -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/ExtensionGlobalVariables endpoint

    .EXAMPLE
        Get-DattoEDRExtensionGlobalVariables -AllResults

        Returns every item from the /api/ExtensionGlobalVariables endpoint by paging through the results

    .EXAMPLE
        Get-DattoEDRExtensionGlobalVariables -Id '1234567890'

        Returns the result of the /api/ExtensionGlobalVariables/{id} endpoint

    .EXAMPLE
        Get-DattoEDRExtensionGlobalVariables -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/ExtensionGlobalVariables/{id} endpoint

    .NOTES
        Endpoint : GET /api/ExtensionGlobalVariables
        Endpoint : GET /api/ExtensionGlobalVariables/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionGlobalVariable/Get-DattoEDRExtensionGlobalVariables.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRExtensionGlobalVariablesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [object]$Filter,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [switch]$AllResults
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/api/ExtensionGlobalVariables/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'
            }
            default {
                $ResourceUri = "/api/ExtensionGlobalVariables"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters
            }
        }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-DattoEDRRequest @InvokeParams

    }

    end {}

}
