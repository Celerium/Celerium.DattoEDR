function New-DattoEDRPoliciesParseCsvFile {
<#
    .SYNOPSIS
        Calls the POST method of the /api/Policies/parseCsvFile endpoint

    .DESCRIPTION
        The New-DattoEDRPoliciesParseCsvFile cmdlet invokes the POST method of the /api/Policies/parseCsvFile endpoint (Calls the /api/Policies/parseCsvFile endpoint)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        New-DattoEDRPoliciesParseCsvFile -WhatIf

        Shows the POST request to the /api/Policies/parseCsvFile endpoint without sending it

    .NOTES
        Endpoint : POST /api/Policies/parseCsvFile

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Policy/New-DattoEDRPoliciesParseCsvFile.html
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

        $ResourceUri = "/api/Policies/parseCsvFile"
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
