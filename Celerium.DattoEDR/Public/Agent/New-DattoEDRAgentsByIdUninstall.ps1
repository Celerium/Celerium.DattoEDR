function New-DattoEDRAgentsByIdUninstall {
<#
    .SYNOPSIS
        Uninstall a agent

    .DESCRIPTION
        The New-DattoEDRAgentsByIdUninstall cmdlet invokes the POST method of the /api/Agents/{id}/uninstall endpoint (Uninstall a agent)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Agent id

    .EXAMPLE
        New-DattoEDRAgentsByIdUninstall -Id '1234567890' -WhatIf

        Shows the POST request to the /api/Agents/{id}/uninstall endpoint without sending it

    .NOTES
        Endpoint : POST /api/Agents/{id}/uninstall

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/New-DattoEDRAgentsByIdUninstall.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Agents/$([System.Uri]::EscapeDataString($Id))/uninstall"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
