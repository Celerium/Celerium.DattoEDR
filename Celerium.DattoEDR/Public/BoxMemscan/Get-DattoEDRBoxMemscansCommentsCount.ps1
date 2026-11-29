function Get-DattoEDRBoxMemscansCommentsCount {
<#
    .SYNOPSIS
        Counts comments of BoxMemscan

    .DESCRIPTION
        The Get-DattoEDRBoxMemscansCommentsCount cmdlet invokes the GET method of the /api/BoxMemscans/{id}/comments/count endpoint (Counts comments of BoxMemscan)

    .PARAMETER Id
        BoxMemscan id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRBoxMemscansCommentsCount -Id '1234567890'

        Returns the result of the /api/BoxMemscans/{id}/comments/count endpoint

    .NOTES
        Endpoint : GET /api/BoxMemscans/{id}/comments/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxMemscan/Get-DattoEDRBoxMemscansCommentsCount.html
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

        $ResourceUri = "/api/BoxMemscans/$([System.Uri]::EscapeDataString($Id))/comments/count"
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
