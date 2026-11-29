function Get-DattoEDRExtensionResultsExtensionVersion {
<#
    .SYNOPSIS
        Fetches belongsTo relation extensionVersion

    .DESCRIPTION
        The Get-DattoEDRExtensionResultsExtensionVersion cmdlet invokes the GET method of the /api/ExtensionResults/{id}/extensionVersion endpoint (Fetches belongsTo relation extensionVersion)

    .PARAMETER Id
        ExtensionResult id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRExtensionResultsExtensionVersion -Id '1234567890'

        Returns the result of the /api/ExtensionResults/{id}/extensionVersion endpoint

    .NOTES
        Endpoint : GET /api/ExtensionResults/{id}/extensionVersion

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResult/Get-DattoEDRExtensionResultsExtensionVersion.html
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

        $ResourceUri = "/api/ExtensionResults/$([System.Uri]::EscapeDataString($Id))/extensionVersion"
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
