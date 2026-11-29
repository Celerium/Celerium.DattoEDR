function Get-DattoEDRExtensionResponsesExtension {
<#
    .SYNOPSIS
        Fetches belongsTo relation extension

    .DESCRIPTION
        The Get-DattoEDRExtensionResponsesExtension cmdlet invokes the GET method of the /api/ExtensionResponses/{id}/extension endpoint (Fetches belongsTo relation extension)

    .PARAMETER Id
        ExtensionResponse id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRExtensionResponsesExtension -Id '1234567890'

        Returns the result of the /api/ExtensionResponses/{id}/extension endpoint

    .NOTES
        Endpoint : GET /api/ExtensionResponses/{id}/extension

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponse/Get-DattoEDRExtensionResponsesExtension.html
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

        $ResourceUri = "/api/ExtensionResponses/$([System.Uri]::EscapeDataString($Id))/extension"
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
