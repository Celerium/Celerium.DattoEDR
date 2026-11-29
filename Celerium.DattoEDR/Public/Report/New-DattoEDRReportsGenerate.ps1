function New-DattoEDRReportsGenerate {
<#
    .SYNOPSIS
        initiates generation of a report

    .DESCRIPTION
        The New-DattoEDRReportsGenerate cmdlet invokes the POST method of the /api/Reports/generate endpoint (initiates generation of a report)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - createdOn (string)
        - data (object)
        - format (string)
        - hostCount (number)
        - id (string)
        - metadata (object)
        - name (string)
        - status (string)
        - summary (string)
        - type (string)

    .EXAMPLE
        New-DattoEDRReportsGenerate -Data @{} -WhatIf

        Shows the POST request to the /api/Reports/generate endpoint without sending it

    .NOTES
        Endpoint : POST /api/Reports/generate

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Report/New-DattoEDRReportsGenerate.html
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

        $ResourceUri = "/api/Reports/generate"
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
