function New-DattoEDRAlertsAllAgentpolicyassignments {
<#
    .SYNOPSIS
        Creates a new instance in agentpolicyassignments of this model

    .DESCRIPTION
        The New-DattoEDRAlertsAllAgentpolicyassignments cmdlet invokes the POST method of the /api/alertsAll/{id}/agentpolicyassignments endpoint (Creates a new instance in agentpolicyassignments of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        AlertAll id

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - active (boolean)
        - agentId (string)
        - assignedOn (string)
        - assignedTo (string)
        - deviceGroupId (string)
        - deviceGroupName (string)
        - id (string)
        - locationId (string)
        - policyActive (boolean)
        - policyDescription (string)
        - policyId (string)
        - policyIsDefault (boolean)
        - policyName (string)
        - policyType (string)
        - policyUpdatedOn (string)

    .EXAMPLE
        New-DattoEDRAlertsAllAgentpolicyassignments -Id '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/alertsAll/{id}/agentpolicyassignments endpoint without sending it

    .NOTES
        Endpoint : POST /api/alertsAll/{id}/agentpolicyassignments

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertAll/New-DattoEDRAlertsAllAgentpolicyassignments.html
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

        $ResourceUri = "/api/alertsAll/$([System.Uri]::EscapeDataString($Id))/agentpolicyassignments"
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
