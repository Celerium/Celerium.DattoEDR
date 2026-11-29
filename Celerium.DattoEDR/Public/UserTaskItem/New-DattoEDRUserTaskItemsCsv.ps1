function New-DattoEDRUserTaskItemsCsv {
<#
    .SYNOPSIS
        Downloads CSV data for the specified filter

    .DESCRIPTION
        The New-DattoEDRUserTaskItemsCsv cmdlet invokes the POST method of the /api/UserTaskItems/csv endpoint (Downloads CSV data for the specified filter)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - agentId (string)
        - createdOn (string)
        - data (object)
        - endedOn (string)
        - id (string)
        - jobId (string)
        - name (string)
        - progress (object)
        - result (object)
        - status (string)
        - statusSetOn (string)
        - type (string)
        - updatedOn (string)
        - userTaskId (string)

    .EXAMPLE
        New-DattoEDRUserTaskItemsCsv -Data @{} -WhatIf

        Shows the POST request to the /api/UserTaskItems/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/UserTaskItems/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserTaskItem/New-DattoEDRUserTaskItemsCsv.html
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

        $ResourceUri = "/api/UserTaskItems/csv"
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
