function Remove-DattoEDRAgentDetails {
<#
    .SYNOPSIS
        Delete all matching records / Delete a model instance by {{id}} from the data source

    .DESCRIPTION
        Parameter set [ List ] - The Remove-DattoEDRAgentDetails cmdlet invokes the DELETE method of the /api/AgentDetails endpoint (Delete all matching records)

        Parameter set [ ById ] - The Remove-DattoEDRAgentDetails cmdlet invokes the DELETE method of the /api/AgentDetails/{id} endpoint (Delete a model instance by {{id}} from the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - where (string) - filter.where object

    .PARAMETER Id
        Model id

    .EXAMPLE
        Remove-DattoEDRAgentDetails -Data @{} -WhatIf

        Shows the DELETE request to the /api/AgentDetails endpoint without sending it

    .EXAMPLE
        Remove-DattoEDRAgentDetails -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/AgentDetails/{id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/AgentDetails
        Endpoint : DELETE /api/AgentDetails/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentDetail/Remove-DattoEDRAgentDetails.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-DattoEDRAgentDetailsById')]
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
                $ResourceUri = "/api/AgentDetails/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'
            }
            default {
                $ResourceUri = "/api/AgentDetails"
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
