function New-DattoEDRAuthenticationRemoveK1Integration {
<#
    .SYNOPSIS
        removes itc integration

    .DESCRIPTION
        The New-DattoEDRAuthenticationRemoveK1Integration cmdlet invokes the POST method of the /api/Authentication/removeK1Integration endpoint (removes itc integration)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        New-DattoEDRAuthenticationRemoveK1Integration -WhatIf

        Shows the POST request to the /api/Authentication/removeK1Integration endpoint without sending it

    .NOTES
        Endpoint : POST /api/Authentication/removeK1Integration

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Authentication/New-DattoEDRAuthenticationRemoveK1Integration.html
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

        $ResourceUri = "/api/Authentication/removeK1Integration"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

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
