function Get-DattoEDRAlertsArchiveResponseCount {
<#
    .SYNOPSIS
        Counts response of AlertArchive

    .DESCRIPTION
        The Get-DattoEDRAlertsArchiveResponseCount cmdlet invokes the GET method of the /api/AlertsArchive/{id}/response/count endpoint (Counts response of AlertArchive)

    .PARAMETER Id
        AlertArchive id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRAlertsArchiveResponseCount -Id '1234567890'

        Returns the result of the /api/AlertsArchive/{id}/response/count endpoint

    .NOTES
        Endpoint : GET /api/AlertsArchive/{id}/response/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertArchive/Get-DattoEDRAlertsArchiveResponseCount.html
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

        $ResourceUri = "/api/AlertsArchive/$([System.Uri]::EscapeDataString($Id))/response/count"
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
