function Get-DattoEDRExtensions {
<#
    .SYNOPSIS
        Calls the GET method of the /api/Extensions endpoint / Calls the GET method of the /api/Extensions/{id} endpoint

    .DESCRIPTION
        Parameter set [ List ] - The Get-DattoEDRExtensions cmdlet invokes the GET method of the /api/Extensions endpoint (Calls the /api/Extensions endpoint)

        Parameter set [ ById ] - The Get-DattoEDRExtensions cmdlet invokes the GET method of the /api/Extensions/{id} endpoint (Calls the /api/Extensions/{id} endpoint)

    .PARAMETER Id
        Extension id

    .EXAMPLE
        Get-DattoEDRExtensions

        Returns the result of the /api/Extensions endpoint

    .EXAMPLE
        Get-DattoEDRExtensions -Id '1234567890'

        Returns the result of the /api/Extensions/{id} endpoint

    .NOTES
        Endpoint : GET /api/Extensions
        Endpoint : GET /api/Extensions/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Extension/Get-DattoEDRExtensions.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-DattoEDRExtensionsById')]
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
                $ResourceUri = "/api/Extensions/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'
            }
            default {
                $ResourceUri = "/api/Extensions"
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
