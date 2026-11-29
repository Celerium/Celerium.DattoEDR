function New-DattoEDRTenantInfoUpdate {
<#
    .SYNOPSIS
        Update instances of the model matched by {{where}} from the data source

    .DESCRIPTION
        The New-DattoEDRTenantInfoUpdate cmdlet invokes the POST method of the /api/TenantInfo/update endpoint (Update instances of the model matched by {{where}} from the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        An object of model property name/value pairs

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

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDRTenantInfoUpdate -Data @{} -WhatIf

        Shows the POST request to the /api/TenantInfo/update endpoint without sending it

    .NOTES
        Endpoint : POST /api/TenantInfo/update

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/TenantInfo/New-DattoEDRTenantInfoUpdate.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/api/TenantInfo/update"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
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
