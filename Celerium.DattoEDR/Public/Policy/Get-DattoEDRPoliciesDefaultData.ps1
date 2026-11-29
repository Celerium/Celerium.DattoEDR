function Get-DattoEDRPoliciesDefaultData {
<#
    .SYNOPSIS
        Calls the GET method of the /api/Policies/getDefaultData endpoint

    .DESCRIPTION
        The Get-DattoEDRPoliciesDefaultData cmdlet invokes the GET method of the /api/Policies/getDefaultData endpoint (Calls the /api/Policies/getDefaultData endpoint)

    .PARAMETER Type
        Policy type

    .EXAMPLE
        Get-DattoEDRPoliciesDefaultData -Type 'Example'

        Returns the result of the /api/Policies/getDefaultData endpoint

    .NOTES
        Endpoint : GET /api/Policies/getDefaultData

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Policy/Get-DattoEDRPoliciesDefaultData.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Type
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Policies/getDefaultData"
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
