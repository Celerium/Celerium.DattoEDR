function Get-DattoEDRUserCommentsAuthor {
<#
    .SYNOPSIS
        Fetches belongsTo relation author

    .DESCRIPTION
        The Get-DattoEDRUserCommentsAuthor cmdlet invokes the GET method of the /api/UserComments/{id}/author endpoint (Fetches belongsTo relation author)

    .PARAMETER Id
        UserComment id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRUserCommentsAuthor -Id '1234567890'

        Returns the result of the /api/UserComments/{id}/author endpoint

    .NOTES
        Endpoint : GET /api/UserComments/{id}/author

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserComment/Get-DattoEDRUserCommentsAuthor.html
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

        $ResourceUri = "/api/UserComments/$([System.Uri]::EscapeDataString($Id))/author"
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
