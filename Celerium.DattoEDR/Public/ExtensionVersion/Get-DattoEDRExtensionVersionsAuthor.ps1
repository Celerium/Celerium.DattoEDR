function Get-DattoEDRExtensionVersionsAuthor {
<#
    .SYNOPSIS
        Fetches belongsTo relation author

    .DESCRIPTION
        The Get-DattoEDRExtensionVersionsAuthor cmdlet invokes the GET method of the /api/ExtensionVersions/{id}/author endpoint (Fetches belongsTo relation author)

    .PARAMETER Id
        ExtensionVersion id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRExtensionVersionsAuthor -Id '1234567890'

        Returns the result of the /api/ExtensionVersions/{id}/author endpoint

    .NOTES
        Endpoint : GET /api/ExtensionVersions/{id}/author

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionVersion/Get-DattoEDRExtensionVersionsAuthor.html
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

        $ResourceUri = "/api/ExtensionVersions/$([System.Uri]::EscapeDataString($Id))/author"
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
