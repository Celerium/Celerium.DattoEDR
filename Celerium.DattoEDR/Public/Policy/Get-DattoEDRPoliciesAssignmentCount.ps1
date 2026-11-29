function Get-DattoEDRPoliciesAssignmentCount {
<#
    .SYNOPSIS
        Calls the GET method of the /api/Policies/{id}/assignmentCount endpoint

    .DESCRIPTION
        The Get-DattoEDRPoliciesAssignmentCount cmdlet invokes the GET method of the /api/Policies/{id}/assignmentCount endpoint (Calls the /api/Policies/{id}/assignmentCount endpoint)

    .PARAMETER Id
        Defines the id value

    .EXAMPLE
        Get-DattoEDRPoliciesAssignmentCount -Id '1234567890'

        Returns the result of the /api/Policies/{id}/assignmentCount endpoint

    .NOTES
        Endpoint : GET /api/Policies/{id}/assignmentCount

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Policy/Get-DattoEDRPoliciesAssignmentCount.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Policies/$([System.Uri]::EscapeDataString($Id))/assignmentCount"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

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
