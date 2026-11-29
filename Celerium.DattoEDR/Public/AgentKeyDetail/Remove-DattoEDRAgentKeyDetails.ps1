function Remove-DattoEDRAgentKeyDetails {
<#
    .SYNOPSIS
        Delete all matching records / Delete a model instance by {{id}} from the data source

    .DESCRIPTION
        Parameter set [ List ] - The Remove-DattoEDRAgentKeyDetails cmdlet invokes the DELETE method of the /api/AgentKeyDetails endpoint (Delete all matching records)

        Parameter set [ ById ] - The Remove-DattoEDRAgentKeyDetails cmdlet invokes the DELETE method of the /api/AgentKeyDetails/{id} endpoint (Delete a model instance by {{id}} from the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - where (string) - filter.where object

    .PARAMETER Id
        Model id

    .EXAMPLE
        Remove-DattoEDRAgentKeyDetails -Data @{} -WhatIf

        Shows the DELETE request to the /api/AgentKeyDetails endpoint without sending it

    .EXAMPLE
        Remove-DattoEDRAgentKeyDetails -Id '1234567890' -WhatIf

        Shows the DELETE request to the /api/AgentKeyDetails/{id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /api/AgentKeyDetails
        Endpoint : DELETE /api/AgentKeyDetails/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentKeyDetail/Remove-DattoEDRAgentKeyDetails.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-DattoEDRAgentKeyDetailsById')]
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
                $ResourceUri = "/api/AgentKeyDetails/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'
            }
            default {
                $ResourceUri = "/api/AgentKeyDetails"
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
