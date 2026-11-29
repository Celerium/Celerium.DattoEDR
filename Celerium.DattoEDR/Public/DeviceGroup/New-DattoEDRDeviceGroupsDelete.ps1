function New-DattoEDRDeviceGroupsDelete {
<#
    .SYNOPSIS
        destroy device groups by filter

    .DESCRIPTION
        The New-DattoEDRDeviceGroupsDelete cmdlet invokes the POST method of the /api/DeviceGroups/delete endpoint (destroy device groups by filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDRDeviceGroupsDelete -Data @{} -WhatIf

        Shows the POST request to the /api/DeviceGroups/delete endpoint without sending it

    .NOTES
        Endpoint : POST /api/DeviceGroups/delete

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/DeviceGroup/New-DattoEDRDeviceGroupsDelete.html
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

        $ResourceUri = "/api/DeviceGroups/delete"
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
