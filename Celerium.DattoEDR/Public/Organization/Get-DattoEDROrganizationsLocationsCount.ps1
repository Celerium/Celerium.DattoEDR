function Get-DattoEDROrganizationsLocationsCount {
<#
    .SYNOPSIS
        Counts locations of Organization

    .DESCRIPTION
        The Get-DattoEDROrganizationsLocationsCount cmdlet invokes the GET method of the /api/Organizations/{id}/locations/count endpoint (Counts locations of Organization)

    .PARAMETER Id
        Organization id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDROrganizationsLocationsCount -Id '1234567890'

        Returns the result of the /api/Organizations/{id}/locations/count endpoint

    .NOTES
        Endpoint : GET /api/Organizations/{id}/locations/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Organization/Get-DattoEDROrganizationsLocationsCount.html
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

        $ResourceUri = "/api/Organizations/$([System.Uri]::EscapeDataString($Id))/locations/count"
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
