function Get-DattoEDRPolicyDetailsScheduledScanJobCount {
<#
    .SYNOPSIS
        Counts scheduledScanJob of PolicyDetail

    .DESCRIPTION
        The Get-DattoEDRPolicyDetailsScheduledScanJobCount cmdlet invokes the GET method of the /api/PolicyDetails/{id}/scheduledScanJob/count endpoint (Counts scheduledScanJob of PolicyDetail)

    .PARAMETER Id
        PolicyDetail id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRPolicyDetailsScheduledScanJobCount -Id '1234567890'

        Returns the result of the /api/PolicyDetails/{id}/scheduledScanJob/count endpoint

    .NOTES
        Endpoint : GET /api/PolicyDetails/{id}/scheduledScanJob/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PolicyDetail/Get-DattoEDRPolicyDetailsScheduledScanJobCount.html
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

        $ResourceUri = "/api/PolicyDetails/$([System.Uri]::EscapeDataString($Id))/scheduledScanJob/count"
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
