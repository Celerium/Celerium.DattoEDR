function Get-DattoEDRWebhookErrorsExtension {
<#
    .SYNOPSIS
        Fetches belongsTo relation extension

    .DESCRIPTION
        The Get-DattoEDRWebhookErrorsExtension cmdlet invokes the GET method of the /api/WebhookErrors/{id}/extension endpoint (Fetches belongsTo relation extension)

    .PARAMETER Id
        WebhookError id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRWebhookErrorsExtension -Id '1234567890'

        Returns the result of the /api/WebhookErrors/{id}/extension endpoint

    .NOTES
        Endpoint : GET /api/WebhookErrors/{id}/extension

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/WebhookError/Get-DattoEDRWebhookErrorsExtension.html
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

        $ResourceUri = "/api/WebhookErrors/$([System.Uri]::EscapeDataString($Id))/extension"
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
