function Get-DattoEDRAlertDetailsCommentsCount {
<#
    .SYNOPSIS
        Counts comments of AlertDetail

    .DESCRIPTION
        The Get-DattoEDRAlertDetailsCommentsCount cmdlet invokes the GET method of the /api/AlertDetails/{id}/comments/count endpoint (Counts comments of AlertDetail)

    .PARAMETER Id
        AlertDetail id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRAlertDetailsCommentsCount -Id '1234567890'

        Returns the result of the /api/AlertDetails/{id}/comments/count endpoint

    .NOTES
        Endpoint : GET /api/AlertDetails/{id}/comments/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertDetail/Get-DattoEDRAlertDetailsCommentsCount.html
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

        $ResourceUri = "/api/AlertDetails/$([System.Uri]::EscapeDataString($Id))/comments/count"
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
