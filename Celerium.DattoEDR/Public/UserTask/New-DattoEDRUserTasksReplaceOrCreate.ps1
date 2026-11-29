function New-DattoEDRUserTasksReplaceOrCreate {
<#
    .SYNOPSIS
        Replace an existing model instance or insert a new one into the data source

    .DESCRIPTION
        The New-DattoEDRUserTasksReplaceOrCreate cmdlet invokes the POST method of the /api/UserTasks/replaceOrCreate endpoint (Replace an existing model instance or insert a new one into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

        Body properties:
        - agentId (string)
        - archived (boolean)
        - createdOn (string)
        - data (object)
        - endedOn (string)
        - id (string)
        - itemCount (number)
        - jobId (string)
        - message (string)
        - name (string)
        - progress (number)
        - relatedId (string)
        - startedOn (string)
        - stats (object)
        - status (string)
        - type (string)
        - userId (string)

    .EXAMPLE
        New-DattoEDRUserTasksReplaceOrCreate -Data @{} -WhatIf

        Shows the POST request to the /api/UserTasks/replaceOrCreate endpoint without sending it

    .NOTES
        Endpoint : POST /api/UserTasks/replaceOrCreate

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserTask/New-DattoEDRUserTasksReplaceOrCreate.html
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

        $ResourceUri = "/api/UserTasks/replaceOrCreate"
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
