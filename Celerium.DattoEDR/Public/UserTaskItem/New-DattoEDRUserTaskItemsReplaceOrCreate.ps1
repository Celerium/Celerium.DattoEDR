function New-DattoEDRUserTaskItemsReplaceOrCreate {
<#
    .SYNOPSIS
        Replace an existing model instance or insert a new one into the data source

    .DESCRIPTION
        The New-DattoEDRUserTaskItemsReplaceOrCreate cmdlet invokes the POST method of the /api/UserTaskItems/replaceOrCreate endpoint (Replace an existing model instance or insert a new one into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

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
        New-DattoEDRUserTaskItemsReplaceOrCreate -Data @{} -WhatIf

        Shows the POST request to the /api/UserTaskItems/replaceOrCreate endpoint without sending it

    .NOTES
        Endpoint : POST /api/UserTaskItems/replaceOrCreate

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserTaskItem/New-DattoEDRUserTaskItemsReplaceOrCreate.html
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

        $ResourceUri = "/api/UserTaskItems/replaceOrCreate"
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
