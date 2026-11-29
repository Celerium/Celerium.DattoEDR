function New-DattoEDRTenantInfoDeleteLogo {
<#
    .SYNOPSIS
        Deletes current logo

    .DESCRIPTION
        The New-DattoEDRTenantInfoDeleteLogo cmdlet invokes the POST method of the /api/TenantInfo/deleteLogo endpoint (Deletes current logo)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        New-DattoEDRTenantInfoDeleteLogo -WhatIf

        Shows the POST request to the /api/TenantInfo/deleteLogo endpoint without sending it

    .NOTES
        Endpoint : POST /api/TenantInfo/deleteLogo

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/TenantInfo/New-DattoEDRTenantInfoDeleteLogo.html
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

        $ResourceUri = "/api/TenantInfo/deleteLogo"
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
