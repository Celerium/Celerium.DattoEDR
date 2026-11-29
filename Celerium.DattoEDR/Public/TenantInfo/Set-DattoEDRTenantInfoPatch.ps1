function Set-DattoEDRTenantInfoPatch {
<#
    .SYNOPSIS
        Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

    .DESCRIPTION
        Parameter set [ List ] - The Set-DattoEDRTenantInfoPatch cmdlet invokes the PATCH method of the /api/TenantInfo endpoint (Patch an existing model instance or insert a new one into the data source)

        Parameter set [ ById ] - The Set-DattoEDRTenantInfoPatch cmdlet invokes the PATCH method of the /api/TenantInfo/{id} endpoint (Patch attributes for a model instance and persist it into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

        Body properties:
        - billingCountryCode (string)
        - billingEmail (string)
        - billingExt (string)
        - billingName (string)
        - billingPhone (string)
        - billingTitle (string)
        - customerNumber (string)
        - id (string)
        - mainCountryCode (string)
        - mainEmail (string)
        - mainExt (string)
        - mainName (string)
        - mainPhone (string)
        - mainTitle (string)
        - maintenanceWindow (string)
        - technicalCountryCode (string)
        - technicalEmail (string)
        - technicalExt (string)
        - technicalName (string)
        - technicalPhone (string)
        - technicalTitle (string)

    .PARAMETER Id
        TenantInfo id

    .EXAMPLE
        Set-DattoEDRTenantInfoPatch -Data @{} -WhatIf

        Shows the PATCH request to the /api/TenantInfo endpoint without sending it

    .EXAMPLE
        Set-DattoEDRTenantInfoPatch -Id '1234567890' -Data @{} -WhatIf

        Shows the PATCH request to the /api/TenantInfo/{id} endpoint without sending it

    .NOTES
        Endpoint : PATCH /api/TenantInfo
        Endpoint : PATCH /api/TenantInfo/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/TenantInfo/Set-DattoEDRTenantInfoPatch.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-DattoEDRTenantInfoByIdPatch')]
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
                $ResourceUri = "/api/TenantInfo/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
            default {
                $ResourceUri = "/api/TenantInfo"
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
