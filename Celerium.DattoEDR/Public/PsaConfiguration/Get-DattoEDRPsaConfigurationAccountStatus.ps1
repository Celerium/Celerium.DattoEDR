function Get-DattoEDRPsaConfigurationAccountStatus {
<#
    .SYNOPSIS
        Calls the GET method of the /api/PsaConfiguration/accountStatus endpoint

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationAccountStatus cmdlet invokes the GET method of the /api/PsaConfiguration/accountStatus endpoint (Calls the /api/PsaConfiguration/accountStatus endpoint)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationAccountStatus

        Returns the result of the /api/PsaConfiguration/accountStatus endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/accountStatus

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationAccountStatus.html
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

        $ResourceUri = "/api/PsaConfiguration/accountStatus"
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
