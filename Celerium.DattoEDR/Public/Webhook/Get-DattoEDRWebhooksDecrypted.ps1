function Get-DattoEDRWebhooksDecrypted {
<#
    .SYNOPSIS
        Find all instances of Webhook with all columns decrypted

    .DESCRIPTION
        The Get-DattoEDRWebhooksDecrypted cmdlet invokes the GET method of the /api/Webhooks/{id}/decrypted endpoint (Find all instances of Webhook with all columns decrypted)

    .PARAMETER Id
        Webhook id

    .PARAMETER Where
        Defines the where value

    .EXAMPLE
        Get-DattoEDRWebhooksDecrypted -Id '1234567890'

        Returns the result of the /api/Webhooks/{id}/decrypted endpoint

    .NOTES
        Endpoint : GET /api/Webhooks/{id}/decrypted

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Webhook/Get-DattoEDRWebhooksDecrypted.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Webhooks/$([System.Uri]::EscapeDataString($Id))/decrypted"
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
