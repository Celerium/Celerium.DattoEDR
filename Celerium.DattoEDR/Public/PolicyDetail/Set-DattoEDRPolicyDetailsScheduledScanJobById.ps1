function Set-DattoEDRPolicyDetailsScheduledScanJobById {
<#
    .SYNOPSIS
        Update a related item by id for scheduledScanJob

    .DESCRIPTION
        The Set-DattoEDRPolicyDetailsScheduledScanJobById cmdlet invokes the PUT method of the /api/PolicyDetails/{id}/scheduledScanJob/{fk} endpoint (Update a related item by id for scheduledScanJob)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        PolicyDetail id

    .PARAMETER Fk
        Foreign key for scheduledScanJob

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
        Set-DattoEDRPolicyDetailsScheduledScanJobById -Id '1234567890' -Fk '1234567890' -Data @{} -WhatIf

        Shows the PUT request to the /api/PolicyDetails/{id}/scheduledScanJob/{fk} endpoint without sending it

    .NOTES
        Endpoint : PUT /api/PolicyDetails/{id}/scheduledScanJob/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PolicyDetail/Set-DattoEDRPolicyDetailsScheduledScanJobById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Fk,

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

        $ResourceUri = "/api/PolicyDetails/$([System.Uri]::EscapeDataString($Id))/scheduledScanJob/$([System.Uri]::EscapeDataString($Fk))"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
