function New-DattoEDRUninstallTokensTrackingsChangeStream {
<#
    .SYNOPSIS
        Create a change stream

    .DESCRIPTION
        The New-DattoEDRUninstallTokensTrackingsChangeStream cmdlet invokes the POST method of the /api/UninstallTokensTrackings/change-stream endpoint (Create a change stream)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - options (string)

    .EXAMPLE
        New-DattoEDRUninstallTokensTrackingsChangeStream -Data @{} -WhatIf

        Shows the POST request to the /api/UninstallTokensTrackings/change-stream endpoint without sending it

    .NOTES
        Endpoint : POST /api/UninstallTokensTrackings/change-stream

        This is a streaming endpoint that keeps the connection open and may not return

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UninstallTokensTracking/New-DattoEDRUninstallTokensTrackingsChangeStream.html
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

        $ResourceUri = "/api/UninstallTokensTrackings/change-stream"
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
