function Get-DattoEDRVsaConfigurationDisconnect {
<#
    .SYNOPSIS
        Disconnects VSA integration

    .DESCRIPTION
        The Get-DattoEDRVsaConfigurationDisconnect cmdlet invokes the GET method of the /api/VsaConfiguration/disconnect endpoint (Disconnects VSA integration)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        Get-DattoEDRVsaConfigurationDisconnect -WhatIf

        Shows the GET request to the /api/VsaConfiguration/disconnect endpoint without sending it

    .NOTES
        Endpoint : GET /api/VsaConfiguration/disconnect

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/VsaConfiguration/Get-DattoEDRVsaConfigurationDisconnect.html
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

        $ResourceUri = "/api/VsaConfiguration/disconnect"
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
