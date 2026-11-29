function Set-DattoEDRLocationsBulkSave {
<#
    .SYNOPSIS
        Updates array of locations

    .DESCRIPTION
        The Set-DattoEDRLocationsBulkSave cmdlet invokes the PATCH method of the /api/Locations/bulkSave endpoint (Updates array of locations)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Set-DattoEDRLocationsBulkSave -Data @{} -WhatIf

        Shows the PATCH request to the /api/Locations/bulkSave endpoint without sending it

    .NOTES
        Endpoint : PATCH /api/Locations/bulkSave

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Location/Set-DattoEDRLocationsBulkSave.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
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

        $ResourceUri = "/api/Locations/bulkSave"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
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
