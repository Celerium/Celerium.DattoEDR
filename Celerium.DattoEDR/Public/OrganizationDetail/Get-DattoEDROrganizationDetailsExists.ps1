function Get-DattoEDROrganizationDetailsExists {
<#
    .SYNOPSIS
        Check whether a model instance exists in the data source

    .DESCRIPTION
        The Get-DattoEDROrganizationDetailsExists cmdlet invokes the GET method of the /api/OrganizationDetails/{id}/exists endpoint (Check whether a model instance exists in the data source)

    .PARAMETER Id
        Model id

    .EXAMPLE
        Get-DattoEDROrganizationDetailsExists -Id '1234567890'

        Returns the result of the /api/OrganizationDetails/{id}/exists endpoint

    .NOTES
        Endpoint : GET /api/OrganizationDetails/{id}/exists

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/OrganizationDetail/Get-DattoEDROrganizationDetailsExists.html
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

        $ResourceUri = "/api/OrganizationDetails/$([System.Uri]::EscapeDataString($Id))/exists"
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
