function New-DattoEDRAgentsRwMetric {
<#
    .SYNOPSIS
        Submit Ransomware metric

    .DESCRIPTION
        The New-DattoEDRAgentsRwMetric cmdlet invokes the POST method of the /api/Agents/rwMetric endpoint (Submit Ransomware metric)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDRAgentsRwMetric -Data @{} -WhatIf

        Shows the POST request to the /api/Agents/rwMetric endpoint without sending it

    .NOTES
        Endpoint : POST /api/Agents/rwMetric

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/New-DattoEDRAgentsRwMetric.html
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

        $ResourceUri = "/api/Agents/rwMetric"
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
