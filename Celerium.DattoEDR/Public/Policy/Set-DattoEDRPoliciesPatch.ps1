function Set-DattoEDRPoliciesPatch {
<#
    .SYNOPSIS
        Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

    .DESCRIPTION
        Parameter set [ List ] - The Set-DattoEDRPoliciesPatch cmdlet invokes the PATCH method of the /api/Policies endpoint (Patch an existing model instance or insert a new one into the data source)

        Parameter set [ ById ] - The Set-DattoEDRPoliciesPatch cmdlet invokes the PATCH method of the /api/Policies/{id} endpoint (Patch attributes for a model instance and persist it into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

        Body properties:
        - active (boolean)
        - createdOn (string)
        - data (object)
        - description (string)
        - disabled (boolean)
        - hash (string)
        - id (string)
        - isDefault (boolean)
        - name (string)
        - type (string)
        - updatedOn (string)

    .PARAMETER Id
        Policy id

    .EXAMPLE
        Set-DattoEDRPoliciesPatch -Data @{} -WhatIf

        Shows the PATCH request to the /api/Policies endpoint without sending it

    .EXAMPLE
        Set-DattoEDRPoliciesPatch -Id '1234567890' -Data @{} -WhatIf

        Shows the PATCH request to the /api/Policies/{id} endpoint without sending it

    .NOTES
        Endpoint : PATCH /api/Policies
        Endpoint : PATCH /api/Policies/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Policy/Set-DattoEDRPoliciesPatch.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-DattoEDRPoliciesByIdPatch')]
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
                $ResourceUri = "/api/Policies/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
            default {
                $ResourceUri = "/api/Policies"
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
