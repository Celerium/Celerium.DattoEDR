function New-DattoEDRRulesLoadFiles {
<#
    .SYNOPSIS
        Calls the POST method of the /api/Rules/loadFiles endpoint

    .DESCRIPTION
        The New-DattoEDRRulesLoadFiles cmdlet invokes the POST method of the /api/Rules/loadFiles endpoint (Calls the /api/Rules/loadFiles endpoint)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        New-DattoEDRRulesLoadFiles -WhatIf

        Shows the POST request to the /api/Rules/loadFiles endpoint without sending it

    .NOTES
        Endpoint : POST /api/Rules/loadFiles

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Rule/New-DattoEDRRulesLoadFiles.html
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

        $ResourceUri = "/api/Rules/loadFiles"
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
