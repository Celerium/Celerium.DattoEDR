function New-DattoEDRAgentsRetrieveLogs {
<#
    .SYNOPSIS
        Retrieve logs for an agent

    .DESCRIPTION
        The New-DattoEDRAgentsRetrieveLogs cmdlet invokes the POST method of the /api/Agents/{id}/retrieveLogs endpoint (Retrieve logs for an agent)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Agent id

    .EXAMPLE
        New-DattoEDRAgentsRetrieveLogs -Id '1234567890' -WhatIf

        Shows the POST request to the /api/Agents/{id}/retrieveLogs endpoint without sending it

    .NOTES
        Endpoint : POST /api/Agents/{id}/retrieveLogs

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/New-DattoEDRAgentsRetrieveLogs.html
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

        $ResourceUri = "/api/Agents/$([System.Uri]::EscapeDataString($Id))/retrieveLogs"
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
