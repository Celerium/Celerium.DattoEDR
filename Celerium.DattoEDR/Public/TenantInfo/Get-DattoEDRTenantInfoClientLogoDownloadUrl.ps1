function Get-DattoEDRTenantInfoClientLogoDownloadUrl {
<#
    .SYNOPSIS
        retrieves client logo download url

    .DESCRIPTION
        The Get-DattoEDRTenantInfoClientLogoDownloadUrl cmdlet invokes the GET method of the /api/TenantInfo/getClientLogoDownloadUrl endpoint (retrieves client logo download url)

    .EXAMPLE
        Get-DattoEDRTenantInfoClientLogoDownloadUrl

        Returns the result of the /api/TenantInfo/getClientLogoDownloadUrl endpoint

    .NOTES
        Endpoint : GET /api/TenantInfo/getClientLogoDownloadUrl

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/TenantInfo/Get-DattoEDRTenantInfoClientLogoDownloadUrl.html
#>

    [CmdletBinding()]
    param (

    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/TenantInfo/getClientLogoDownloadUrl"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-DattoEDRRequest @InvokeParams

    }

    end {}

}
