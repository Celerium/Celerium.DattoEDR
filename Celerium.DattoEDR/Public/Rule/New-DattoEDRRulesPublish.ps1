function New-DattoEDRRulesPublish {
<#
    .SYNOPSIS
        Publishes active rules to S3

    .DESCRIPTION
        The New-DattoEDRRulesPublish cmdlet invokes the POST method of the /api/Rules/publish endpoint (Publishes active rules to S3)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        New-DattoEDRRulesPublish -WhatIf

        Shows the POST request to the /api/Rules/publish endpoint without sending it

    .NOTES
        Endpoint : POST /api/Rules/publish

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Rule/New-DattoEDRRulesPublish.html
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

        $ResourceUri = "/api/Rules/publish"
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
