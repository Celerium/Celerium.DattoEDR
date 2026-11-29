function Get-DattoEDRQuarantinedFilesUpdateddBy {
<#
    .SYNOPSIS
        Fetches belongsTo relation updateddBy

    .DESCRIPTION
        The Get-DattoEDRQuarantinedFilesUpdateddBy cmdlet invokes the GET method of the /api/QuarantinedFiles/{id}/updateddBy endpoint (Fetches belongsTo relation updateddBy)

    .PARAMETER Id
        QuarantinedFile id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRQuarantinedFilesUpdateddBy -Id '1234567890'

        Returns the result of the /api/QuarantinedFiles/{id}/updateddBy endpoint

    .NOTES
        Endpoint : GET /api/QuarantinedFiles/{id}/updateddBy

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/QuarantinedFile/Get-DattoEDRQuarantinedFilesUpdateddBy.html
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

        $ResourceUri = "/api/QuarantinedFiles/$([System.Uri]::EscapeDataString($Id))/updateddBy"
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
