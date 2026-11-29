function New-DattoEDRAgentsProgress {
<#
    .SYNOPSIS
        Survey deployment progress heartbeats using authenticator

    .DESCRIPTION
        The New-DattoEDRAgentsProgress cmdlet invokes the POST method of the /api/Agents/progress endpoint (Survey deployment progress heartbeats using authenticator)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        New-DattoEDRAgentsProgress -WhatIf

        Shows the POST request to the /api/Agents/progress endpoint without sending it

    .NOTES
        Endpoint : POST /api/Agents/progress

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/New-DattoEDRAgentsProgress.html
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

        $ResourceUri = "/api/Agents/progress"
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
