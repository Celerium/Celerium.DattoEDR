function Get-DattoEDRAlertsAllResponseCount {
<#
    .SYNOPSIS
        Counts response of AlertAll

    .DESCRIPTION
        The Get-DattoEDRAlertsAllResponseCount cmdlet invokes the GET method of the /api/alertsAll/{id}/response/count endpoint (Counts response of AlertAll)

    .PARAMETER Id
        AlertAll id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRAlertsAllResponseCount -Id '1234567890'

        Returns the result of the /api/alertsAll/{id}/response/count endpoint

    .NOTES
        Endpoint : GET /api/alertsAll/{id}/response/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertAll/Get-DattoEDRAlertsAllResponseCount.html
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

        $ResourceUri = "/api/alertsAll/$([System.Uri]::EscapeDataString($Id))/response/count"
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
