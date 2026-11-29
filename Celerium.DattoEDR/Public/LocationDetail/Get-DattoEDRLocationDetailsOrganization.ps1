function Get-DattoEDRLocationDetailsOrganization {
<#
    .SYNOPSIS
        Fetches belongsTo relation organization

    .DESCRIPTION
        The Get-DattoEDRLocationDetailsOrganization cmdlet invokes the GET method of the /api/LocationDetails/{id}/organization endpoint (Fetches belongsTo relation organization)

    .PARAMETER Id
        LocationDetail id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRLocationDetailsOrganization -Id '1234567890'

        Returns the result of the /api/LocationDetails/{id}/organization endpoint

    .NOTES
        Endpoint : GET /api/LocationDetails/{id}/organization

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/LocationDetail/Get-DattoEDRLocationDetailsOrganization.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [bool]$Refresh
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/LocationDetails/$([System.Uri]::EscapeDataString($Id))/organization"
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
