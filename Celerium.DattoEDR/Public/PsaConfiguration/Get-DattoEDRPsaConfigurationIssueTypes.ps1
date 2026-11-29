function Get-DattoEDRPsaConfigurationIssueTypes {
<#
    .SYNOPSIS
        Calls the GET method of the /api/PsaConfiguration/issueTypes endpoint

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationIssueTypes cmdlet invokes the GET method of the /api/PsaConfiguration/issueTypes endpoint (Calls the /api/PsaConfiguration/issueTypes endpoint)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationIssueTypes

        Returns the result of the /api/PsaConfiguration/issueTypes endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/issueTypes

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationIssueTypes.html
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

        $ResourceUri = "/api/PsaConfiguration/issueTypes"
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
