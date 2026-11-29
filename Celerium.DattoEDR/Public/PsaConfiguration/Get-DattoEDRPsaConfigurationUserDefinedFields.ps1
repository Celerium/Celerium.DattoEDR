function Get-DattoEDRPsaConfigurationUserDefinedFields {
<#
    .SYNOPSIS
        Calls the GET method of the /api/PsaConfiguration/userDefinedFields endpoint

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationUserDefinedFields cmdlet invokes the GET method of the /api/PsaConfiguration/userDefinedFields endpoint (Calls the /api/PsaConfiguration/userDefinedFields endpoint)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationUserDefinedFields

        Returns the result of the /api/PsaConfiguration/userDefinedFields endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/userDefinedFields

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationUserDefinedFields.html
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

        $ResourceUri = "/api/PsaConfiguration/userDefinedFields"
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
