function Get-DattoEDRRuleDetails {
<#
    .SYNOPSIS
        Calls the GET method of the /api/RuleDetails endpoint

    .DESCRIPTION
        The Get-DattoEDRRuleDetails cmdlet invokes the GET method of the /api/RuleDetails endpoint (Calls the /api/RuleDetails endpoint)

    .EXAMPLE
        Get-DattoEDRRuleDetails

        Returns the result of the /api/RuleDetails endpoint

    .NOTES
        Endpoint : GET /api/RuleDetails

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RuleDetail/Get-DattoEDRRuleDetails.html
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

        $ResourceUri = "/api/RuleDetails"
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
