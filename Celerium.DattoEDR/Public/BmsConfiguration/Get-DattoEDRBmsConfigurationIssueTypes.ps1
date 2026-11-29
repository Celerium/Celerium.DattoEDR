function Get-DattoEDRBmsConfigurationIssueTypes {
<#
    .SYNOPSIS
        Calls the GET method of the /api/BmsConfiguration/issueTypes endpoint

    .DESCRIPTION
        The Get-DattoEDRBmsConfigurationIssueTypes cmdlet invokes the GET method of the /api/BmsConfiguration/issueTypes endpoint (Calls the /api/BmsConfiguration/issueTypes endpoint)

    .EXAMPLE
        Get-DattoEDRBmsConfigurationIssueTypes

        Returns the result of the /api/BmsConfiguration/issueTypes endpoint

    .NOTES
        Endpoint : GET /api/BmsConfiguration/issueTypes

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BmsConfiguration/Get-DattoEDRBmsConfigurationIssueTypes.html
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

        $ResourceUri = "/api/BmsConfiguration/issueTypes"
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
