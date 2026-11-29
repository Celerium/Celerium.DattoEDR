function Set-DattoEDRSuppressionRulePublishHistoryPatch {
<#
    .SYNOPSIS
        Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

    .DESCRIPTION
        Parameter set [ List ] - The Set-DattoEDRSuppressionRulePublishHistoryPatch cmdlet invokes the PATCH method of the /api/SuppressionRulePublishHistory endpoint (Patch an existing model instance or insert a new one into the data source)

        Parameter set [ ById ] - The Set-DattoEDRSuppressionRulePublishHistoryPatch cmdlet invokes the PATCH method of the /api/SuppressionRulePublishHistory/{id} endpoint (Patch attributes for a model instance and persist it into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

        Body properties:
        - createdOn (string)
        - id (string)
        - manifest (object)
        - publishedBy (string)

    .PARAMETER Id
        SuppressionRulePublishHistory id

    .EXAMPLE
        Set-DattoEDRSuppressionRulePublishHistoryPatch -Data @{} -WhatIf

        Shows the PATCH request to the /api/SuppressionRulePublishHistory endpoint without sending it

    .EXAMPLE
        Set-DattoEDRSuppressionRulePublishHistoryPatch -Id '1234567890' -Data @{} -WhatIf

        Shows the PATCH request to the /api/SuppressionRulePublishHistory/{id} endpoint without sending it

    .NOTES
        Endpoint : PATCH /api/SuppressionRulePublishHistory
        Endpoint : PATCH /api/SuppressionRulePublishHistory/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRulePublishHistory/Set-DattoEDRSuppressionRulePublishHistoryPatch.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-DattoEDRSuppressionRulePublishHistoryByIdPatch')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, ParameterSetName = 'List')]
        [Parameter(Mandatory = $true, ParameterSetName = 'ById')]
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

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/api/SuppressionRulePublishHistory/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
            default {
                $ResourceUri = "/api/SuppressionRulePublishHistory"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
        }

        $InvokeParams = @{
            Method      = 'PATCH'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PATCH)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
