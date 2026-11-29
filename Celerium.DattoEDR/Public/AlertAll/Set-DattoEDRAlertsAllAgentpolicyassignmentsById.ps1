function Set-DattoEDRAlertsAllAgentpolicyassignmentsById {
<#
    .SYNOPSIS
        Update a related item by id for agentpolicyassignments

    .DESCRIPTION
        The Set-DattoEDRAlertsAllAgentpolicyassignmentsById cmdlet invokes the PUT method of the /api/alertsAll/{id}/agentpolicyassignments/{fk} endpoint (Update a related item by id for agentpolicyassignments)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        AlertAll id

    .PARAMETER Fk
        Foreign key for agentpolicyassignments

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
        Set-DattoEDRAlertsAllAgentpolicyassignmentsById -Id '1234567890' -Fk '1234567890' -Data @{} -WhatIf

        Shows the PUT request to the /api/alertsAll/{id}/agentpolicyassignments/{fk} endpoint without sending it

    .NOTES
        Endpoint : PUT /api/alertsAll/{id}/agentpolicyassignments/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertAll/Set-DattoEDRAlertsAllAgentpolicyassignmentsById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Fk,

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

        $ResourceUri = "/api/alertsAll/$([System.Uri]::EscapeDataString($Id))/agentpolicyassignments/$([System.Uri]::EscapeDataString($Fk))"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
