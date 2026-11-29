function New-DattoEDRSettingsUpdateRestrictNonUsPersonnel {
<#
    .SYNOPSIS
        when enabled will deny instance access to users in the Global-OutsideUs group

    .DESCRIPTION
        The New-DattoEDRSettingsUpdateRestrictNonUsPersonnel cmdlet invokes the POST method of the /api/Settings/updateRestrictNonUsPersonnel endpoint (when enabled will deny instance access to users in the Global-OutsideUs group)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - id (string)
        - name (string)
        - value (string)

    .EXAMPLE
        New-DattoEDRSettingsUpdateRestrictNonUsPersonnel -Data @{} -WhatIf

        Shows the POST request to the /api/Settings/updateRestrictNonUsPersonnel endpoint without sending it

    .NOTES
        Endpoint : POST /api/Settings/updateRestrictNonUsPersonnel

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/New-DattoEDRSettingsUpdateRestrictNonUsPersonnel.html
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

        $ResourceUri = "/api/Settings/updateRestrictNonUsPersonnel"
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
