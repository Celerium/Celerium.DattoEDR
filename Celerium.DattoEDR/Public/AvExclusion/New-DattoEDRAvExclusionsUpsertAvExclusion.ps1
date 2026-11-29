function New-DattoEDRAvExclusionsUpsertAvExclusion {
<#
    .SYNOPSIS
        Calls the POST method of the /api/AvExclusions/upsertAvExclusion endpoint

    .DESCRIPTION
        The New-DattoEDRAvExclusionsUpsertAvExclusion cmdlet invokes the POST method of the /api/AvExclusions/upsertAvExclusion endpoint (Calls the /api/AvExclusions/upsertAvExclusion endpoint)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - createdOn (string)
        - id (string)
        - type (string)
        - value (string)

    .EXAMPLE
        New-DattoEDRAvExclusionsUpsertAvExclusion -Data @{} -WhatIf

        Shows the POST request to the /api/AvExclusions/upsertAvExclusion endpoint without sending it

    .NOTES
        Endpoint : POST /api/AvExclusions/upsertAvExclusion

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AvExclusion/New-DattoEDRAvExclusionsUpsertAvExclusion.html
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

        $ResourceUri = "/api/AvExclusions/upsertAvExclusion"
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
