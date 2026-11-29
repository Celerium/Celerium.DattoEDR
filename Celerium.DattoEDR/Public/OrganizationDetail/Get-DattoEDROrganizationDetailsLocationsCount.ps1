function Get-DattoEDROrganizationDetailsLocationsCount {
<#
    .SYNOPSIS
        Counts locations of OrganizationDetail

    .DESCRIPTION
        The Get-DattoEDROrganizationDetailsLocationsCount cmdlet invokes the GET method of the /api/OrganizationDetails/{id}/locations/count endpoint (Counts locations of OrganizationDetail)

    .PARAMETER Id
        OrganizationDetail id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDROrganizationDetailsLocationsCount -Id '1234567890'

        Returns the result of the /api/OrganizationDetails/{id}/locations/count endpoint

    .NOTES
        Endpoint : GET /api/OrganizationDetails/{id}/locations/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/OrganizationDetail/Get-DattoEDROrganizationDetailsLocationsCount.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/OrganizationDetails/$([System.Uri]::EscapeDataString($Id))/locations/count"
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
