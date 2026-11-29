function Remove-DattoEDRAgentMetrics {
<#
    .SYNOPSIS
        Delete all matching records / Delete a model instance by {{id}} from the data source

    .DESCRIPTION
        Parameter set [ List ] - The Remove-DattoEDRAgentMetrics cmdlet invokes the DELETE method of the /api/AgentMetrics endpoint (Delete all matching records)

        Parameter set [ ById ] - The Remove-DattoEDRAgentMetrics cmdlet invokes the DELETE method of the /api/AgentMetrics/{id} endpoint (Delete a model instance by {{id}} from the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - where (string) - filter.where object

    .PARAMETER Id
        Model id

    .EXAMPLE
        Remove-DattoEDRAgentMetrics -Data @{} -WhatIf

        Shows the DELETE request to the /api/AgentMetrics endpoint without sending it

    .EXAMPLE
        Remove-DattoEDRAgentMetrics -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/AgentMetrics/{id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/AgentMetrics
        Endpoint : DELETE /api/AgentMetrics/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentMetric/Remove-DattoEDRAgentMetrics.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-DattoEDRAgentMetricsById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, ParameterSetName = 'List')]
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
                $ResourceUri = "/api/AgentMetrics/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'
            }
            default {
                $ResourceUri = "/api/AgentMetrics"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
        }

        $InvokeParams = @{
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
