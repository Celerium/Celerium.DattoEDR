function Set-DattoEDRResponseOverrideByIdPatch {
<#
    .SYNOPSIS
        Calls the PATCH method of the /api/ResponseOverride/{id} endpoint

    .DESCRIPTION
        The Set-DattoEDRResponseOverrideByIdPatch cmdlet invokes the PATCH method of the /api/ResponseOverride/{id} endpoint (Calls the /api/ResponseOverride/{id} endpoint)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Defines the id value

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - createdOn (string)
        - id (string)
        - isolateHost (boolean)
        - killProcess (boolean)
        - policyId (string)
        - quarantineFile (boolean)
        - ruleId (string)

    .EXAMPLE
        Set-DattoEDRResponseOverrideByIdPatch -Id '1234567890' -Data @{} -WhatIf

        Shows the PATCH request to the /api/ResponseOverride/{id} endpoint without sending it

    .NOTES
        Endpoint : PATCH /api/ResponseOverride/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ResponseOverride/Set-DattoEDRResponseOverrideByIdPatch.html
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

        $ResourceUri = "/api/ResponseOverride/$([System.Uri]::EscapeDataString($Id))"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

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
