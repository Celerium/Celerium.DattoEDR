function Get-DattoEDRAlertsResponseCount {
<#
    .SYNOPSIS
        Counts response of Alert

    .DESCRIPTION
        The Get-DattoEDRAlertsResponseCount cmdlet invokes the GET method of the /api/Alerts/{id}/response/count endpoint (Counts response of Alert)

    .PARAMETER Id
        Alert id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRAlertsResponseCount -Id '1234567890'

        Returns the result of the /api/Alerts/{id}/response/count endpoint

    .NOTES
        Endpoint : GET /api/Alerts/{id}/response/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Alert/Get-DattoEDRAlertsResponseCount.html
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

        $ResourceUri = "/api/Alerts/$([System.Uri]::EscapeDataString($Id))/response/count"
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
