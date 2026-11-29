function Get-DattoEDRPulsewayConfigurationDisconnect {
<#
    .SYNOPSIS
        Disconnects PULSEWAY integration

    .DESCRIPTION
        The Get-DattoEDRPulsewayConfigurationDisconnect cmdlet invokes the GET method of the /api/PulsewayConfiguration/disconnect endpoint (Disconnects PULSEWAY integration)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        Get-DattoEDRPulsewayConfigurationDisconnect -WhatIf

        Shows the GET request to the /api/PulsewayConfiguration/disconnect endpoint without sending it

    .NOTES
        Endpoint : GET /api/PulsewayConfiguration/disconnect

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PulsewayConfiguration/Get-DattoEDRPulsewayConfigurationDisconnect.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (

    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/PulsewayConfiguration/disconnect"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Destructive = $true
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (GET)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
