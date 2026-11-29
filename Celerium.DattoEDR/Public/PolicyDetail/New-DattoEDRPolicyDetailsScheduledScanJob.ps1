function New-DattoEDRPolicyDetailsScheduledScanJob {
<#
    .SYNOPSIS
        Creates a new instance in scheduledScanJob of this model

    .DESCRIPTION
        The New-DattoEDRPolicyDetailsScheduledScanJob cmdlet invokes the POST method of the /api/PolicyDetails/{id}/scheduledScanJob endpoint (Creates a new instance in scheduledScanJob of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        PolicyDetail id

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - createdOn (string)
        - data (object)
        - id (string)
        - name (string)
        - relatedId (string)
        - schedule (string)
        - timezone (string)
        - timezoneOffset (string)
        - userId (string)

    .EXAMPLE
        New-DattoEDRPolicyDetailsScheduledScanJob -Id '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/PolicyDetails/{id}/scheduledScanJob endpoint without sending it

    .NOTES
        Endpoint : POST /api/PolicyDetails/{id}/scheduledScanJob

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PolicyDetail/New-DattoEDRPolicyDetailsScheduledScanJob.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true)]
        [object]$Data
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/api/PolicyDetails/$([System.Uri]::EscapeDataString($Id))/scheduledScanJob"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
