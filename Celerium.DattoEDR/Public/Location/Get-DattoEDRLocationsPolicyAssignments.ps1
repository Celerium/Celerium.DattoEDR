function Get-DattoEDRLocationsPolicyAssignments {
<#
    .SYNOPSIS
        Calls the GET method of the /api/Locations/{id}/policyAssignments endpoint

    .DESCRIPTION
        The Get-DattoEDRLocationsPolicyAssignments cmdlet invokes the GET method of the /api/Locations/{id}/policyAssignments endpoint (Calls the /api/Locations/{id}/policyAssignments endpoint)

    .PARAMETER Id
        Location ID

    .PARAMETER Filter
        Defines the filter value

    .PARAMETER AllResults
        Returns all items from the endpoint by paging through the results

        The limit & skip properties of the filter parameter are used to page. Any other filter property is kept

    .EXAMPLE
        Get-DattoEDRLocationsPolicyAssignments -Id '1234567890'

        Returns the result of the /api/Locations/{id}/policyAssignments endpoint

    .EXAMPLE
        Get-DattoEDRLocationsPolicyAssignments -Id '1234567890' -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/Locations/{id}/policyAssignments endpoint

    .EXAMPLE
        Get-DattoEDRLocationsPolicyAssignments -Id '1234567890' -AllResults

        Returns every item from the /api/Locations/{id}/policyAssignments endpoint by paging through the results

    .NOTES
        Endpoint : GET /api/Locations/{id}/policyAssignments

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Location/Get-DattoEDRLocationsPolicyAssignments.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [object]$Filter,

        [Parameter(Mandatory = $false)]
        [switch]$AllResults
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Locations/$([System.Uri]::EscapeDataString($Id))/policyAssignments"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-DattoEDRRequest @InvokeParams

    }

    end {}

}
