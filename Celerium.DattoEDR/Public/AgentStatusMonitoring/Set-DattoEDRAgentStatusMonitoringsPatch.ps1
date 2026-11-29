function Set-DattoEDRAgentStatusMonitoringsPatch {
<#
    .SYNOPSIS
        Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

    .DESCRIPTION
        Parameter set [ List ] - The Set-DattoEDRAgentStatusMonitoringsPatch cmdlet invokes the PATCH method of the /api/AgentStatusMonitorings endpoint (Patch an existing model instance or insert a new one into the data source)

        Parameter set [ ById ] - The Set-DattoEDRAgentStatusMonitoringsPatch cmdlet invokes the PATCH method of the /api/AgentStatusMonitorings/{id} endpoint (Patch attributes for a model instance and persist it into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

        Body properties:
        - agentId (string)
        - createdOn (string)
        - currentStatus (string)
        - id (string)
        - prevStatus (string)

    .PARAMETER Id
        AgentStatusMonitoring id

    .EXAMPLE
        Set-DattoEDRAgentStatusMonitoringsPatch -Data @{} -WhatIf

        Shows the PATCH request to the /api/AgentStatusMonitorings endpoint without sending it

    .EXAMPLE
        Set-DattoEDRAgentStatusMonitoringsPatch -Id '1234567890' -Data @{} -WhatIf

        Shows the PATCH request to the /api/AgentStatusMonitorings/{id} endpoint without sending it

    .NOTES
        Endpoint : PATCH /api/AgentStatusMonitorings
        Endpoint : PATCH /api/AgentStatusMonitorings/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentStatusMonitoring/Set-DattoEDRAgentStatusMonitoringsPatch.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-DattoEDRAgentStatusMonitoringsByIdPatch')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, ParameterSetName = 'List')]
        [Parameter(Mandatory = $true, ParameterSetName = 'ById')]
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
                $ResourceUri = "/api/AgentStatusMonitorings/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
            default {
                $ResourceUri = "/api/AgentStatusMonitorings"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
        }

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
