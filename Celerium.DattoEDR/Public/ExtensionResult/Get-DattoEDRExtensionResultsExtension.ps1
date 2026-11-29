function Get-DattoEDRExtensionResultsExtension {
<#
    .SYNOPSIS
        Fetches belongsTo relation extension

    .DESCRIPTION
        The Get-DattoEDRExtensionResultsExtension cmdlet invokes the GET method of the /api/ExtensionResults/{id}/extension endpoint (Fetches belongsTo relation extension)

    .PARAMETER Id
        ExtensionResult id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRExtensionResultsExtension -Id '1234567890'

        Returns the result of the /api/ExtensionResults/{id}/extension endpoint

    .NOTES
        Endpoint : GET /api/ExtensionResults/{id}/extension

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResult/Get-DattoEDRExtensionResultsExtension.html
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

        $ResourceUri = "/api/ExtensionResults/$([System.Uri]::EscapeDataString($Id))/extension"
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
