function Get-DattoEDRWebhookErrorsChangeStream {
<#
    .SYNOPSIS
        Create a change stream

    .DESCRIPTION
        The Get-DattoEDRWebhookErrorsChangeStream cmdlet invokes the GET method of the /api/WebhookErrors/change-stream endpoint (Create a change stream)

    .PARAMETER Options
        Defines the options value

    .EXAMPLE
        Get-DattoEDRWebhookErrorsChangeStream

        Returns the result of the /api/WebhookErrors/change-stream endpoint

    .NOTES
        Endpoint : GET /api/WebhookErrors/change-stream

        This is a streaming endpoint that keeps the connection open and may not return

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/WebhookError/Get-DattoEDRWebhookErrorsChangeStream.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Options
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/WebhookErrors/change-stream"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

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
