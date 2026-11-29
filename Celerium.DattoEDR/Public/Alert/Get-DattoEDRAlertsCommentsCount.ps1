function Get-DattoEDRAlertsCommentsCount {
<#
    .SYNOPSIS
        Counts comments of Alert

    .DESCRIPTION
        The Get-DattoEDRAlertsCommentsCount cmdlet invokes the GET method of the /api/Alerts/{id}/comments/count endpoint (Counts comments of Alert)

    .PARAMETER Id
        Alert id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRAlertsCommentsCount -Id '1234567890'

        Returns the result of the /api/Alerts/{id}/comments/count endpoint

    .NOTES
        Endpoint : GET /api/Alerts/{id}/comments/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Alert/Get-DattoEDRAlertsCommentsCount.html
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

        $ResourceUri = "/api/Alerts/$([System.Uri]::EscapeDataString($Id))/comments/count"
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
