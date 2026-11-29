function New-DattoEDRAgentDetailsDeviceGroup {
<#
    .SYNOPSIS
        Creates a new instance in deviceGroup of this model

    .DESCRIPTION
        The New-DattoEDRAgentDetailsDeviceGroup cmdlet invokes the POST method of the /api/AgentDetails/{id}/deviceGroup endpoint (Creates a new instance in deviceGroup of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        AgentDetail id

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - createdOn (string)
        - description (string)
        - deviceType (object)
        - id (string)
        - name (string)

    .EXAMPLE
        New-DattoEDRAgentDetailsDeviceGroup -Id '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/AgentDetails/{id}/deviceGroup endpoint without sending it

    .NOTES
        Endpoint : POST /api/AgentDetails/{id}/deviceGroup

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentDetail/New-DattoEDRAgentDetailsDeviceGroup.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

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

        $ResourceUri = "/api/AgentDetails/$([System.Uri]::EscapeDataString($Id))/deviceGroup"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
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
