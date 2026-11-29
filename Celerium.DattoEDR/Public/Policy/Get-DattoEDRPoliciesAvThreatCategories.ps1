function Get-DattoEDRPoliciesAvThreatCategories {
<#
    .SYNOPSIS
        Calls the GET method of the /api/Policies/getAvThreatCategories endpoint

    .DESCRIPTION
        The Get-DattoEDRPoliciesAvThreatCategories cmdlet invokes the GET method of the /api/Policies/getAvThreatCategories endpoint (Calls the /api/Policies/getAvThreatCategories endpoint)

    .EXAMPLE
        Get-DattoEDRPoliciesAvThreatCategories

        Returns the result of the /api/Policies/getAvThreatCategories endpoint

    .NOTES
        Endpoint : GET /api/Policies/getAvThreatCategories

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Policy/Get-DattoEDRPoliciesAvThreatCategories.html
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

        $ResourceUri = "/api/Policies/getAvThreatCategories"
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
