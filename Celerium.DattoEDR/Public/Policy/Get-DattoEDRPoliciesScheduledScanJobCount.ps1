function Get-DattoEDRPoliciesScheduledScanJobCount {
<#
    .SYNOPSIS
        Counts scheduledScanJob of Policy

    .DESCRIPTION
        The Get-DattoEDRPoliciesScheduledScanJobCount cmdlet invokes the GET method of the /api/Policies/{id}/scheduledScanJob/count endpoint (Counts scheduledScanJob of Policy)

    .PARAMETER Id
        Policy id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRPoliciesScheduledScanJobCount -Id '1234567890'

        Returns the result of the /api/Policies/{id}/scheduledScanJob/count endpoint

    .NOTES
        Endpoint : GET /api/Policies/{id}/scheduledScanJob/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Policy/Get-DattoEDRPoliciesScheduledScanJobCount.html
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

        $ResourceUri = "/api/Policies/$([System.Uri]::EscapeDataString($Id))/scheduledScanJob/count"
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
