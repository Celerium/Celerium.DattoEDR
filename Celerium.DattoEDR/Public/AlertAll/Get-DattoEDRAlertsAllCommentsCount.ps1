function Get-DattoEDRAlertsAllCommentsCount {
<#
    .SYNOPSIS
        Counts comments of AlertAll

    .DESCRIPTION
        The Get-DattoEDRAlertsAllCommentsCount cmdlet invokes the GET method of the /api/alertsAll/{id}/comments/count endpoint (Counts comments of AlertAll)

    .PARAMETER Id
        AlertAll id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRAlertsAllCommentsCount -Id '1234567890'

        Returns the result of the /api/alertsAll/{id}/comments/count endpoint

    .NOTES
        Endpoint : GET /api/alertsAll/{id}/comments/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertAll/Get-DattoEDRAlertsAllCommentsCount.html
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

        $ResourceUri = "/api/alertsAll/$([System.Uri]::EscapeDataString($Id))/comments/count"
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
