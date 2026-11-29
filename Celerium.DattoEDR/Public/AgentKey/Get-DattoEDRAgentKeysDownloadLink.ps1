function Get-DattoEDRAgentKeysDownloadLink {
<#
    .SYNOPSIS
        Get link for agent download

    .DESCRIPTION
        The Get-DattoEDRAgentKeysDownloadLink cmdlet invokes the GET method of the /api/AgentKeys/downloadLink endpoint (Get link for agent download)

    .PARAMETER LocationId
        Defines the locationId value

    .PARAMETER Processor
        Defines the processor value

    .EXAMPLE
        Get-DattoEDRAgentKeysDownloadLink -LocationId '1234567890' -Processor 'Example'

        Returns the result of the /api/AgentKeys/downloadLink endpoint

    .NOTES
        Endpoint : GET /api/AgentKeys/downloadLink

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentKey/Get-DattoEDRAgentKeysDownloadLink.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LocationId,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Processor
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/AgentKeys/downloadLink"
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
