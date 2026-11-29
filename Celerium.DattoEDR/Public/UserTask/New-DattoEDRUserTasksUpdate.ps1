function New-DattoEDRUserTasksUpdate {
<#
    .SYNOPSIS
        Update instances of the model matched by {{where}} from the data source

    .DESCRIPTION
        The New-DattoEDRUserTasksUpdate cmdlet invokes the POST method of the /api/UserTasks/update endpoint (Update instances of the model matched by {{where}} from the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        An object of model property name/value pairs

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

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDRUserTasksUpdate -Data @{} -WhatIf

        Shows the POST request to the /api/UserTasks/update endpoint without sending it

    .NOTES
        Endpoint : POST /api/UserTasks/update

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserTask/New-DattoEDRUserTasksUpdate.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/api/UserTasks/update"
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
