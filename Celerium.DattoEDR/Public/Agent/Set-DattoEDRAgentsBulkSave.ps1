function Set-DattoEDRAgentsBulkSave {
<#
    .SYNOPSIS
        Updates array of agents

    .DESCRIPTION
        The Set-DattoEDRAgentsBulkSave cmdlet invokes the PATCH method of the /api/Agents/bulkSave endpoint (Updates array of agents)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Set-DattoEDRAgentsBulkSave -Data @{} -WhatIf

        Shows the PATCH request to the /api/Agents/bulkSave endpoint without sending it

    .NOTES
        Endpoint : PATCH /api/Agents/bulkSave

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Set-DattoEDRAgentsBulkSave.html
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

        $ResourceUri = "/api/Agents/bulkSave"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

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
