function Get-DattoEDRExtensionVersionsResultsCount {
<#
    .SYNOPSIS
        Counts results of ExtensionVersion

    .DESCRIPTION
        The Get-DattoEDRExtensionVersionsResultsCount cmdlet invokes the GET method of the /api/ExtensionVersions/{id}/results/count endpoint (Counts results of ExtensionVersion)

    .PARAMETER Id
        ExtensionVersion id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRExtensionVersionsResultsCount -Id '1234567890'

        Returns the result of the /api/ExtensionVersions/{id}/results/count endpoint

    .NOTES
        Endpoint : GET /api/ExtensionVersions/{id}/results/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionVersion/Get-DattoEDRExtensionVersionsResultsCount.html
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

        $ResourceUri = "/api/ExtensionVersions/$([System.Uri]::EscapeDataString($Id))/results/count"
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
