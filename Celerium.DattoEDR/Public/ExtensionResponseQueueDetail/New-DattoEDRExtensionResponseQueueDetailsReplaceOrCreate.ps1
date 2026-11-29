function New-DattoEDRExtensionResponseQueueDetailsReplaceOrCreate {
<#
    .SYNOPSIS
        Replace an existing model instance or insert a new one into the data source

    .DESCRIPTION
        The New-DattoEDRExtensionResponseQueueDetailsReplaceOrCreate cmdlet invokes the POST method of the /api/ExtensionResponseQueueDetails/replaceOrCreate endpoint (Replace an existing model instance or insert a new one into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

        Body properties:
        - agentId (string)
        - alertId (string)
        - createdOn (string)
        - data (object)
        - email (string)
        - endedOn (string)
        - extensionId (string)
        - extensionName (string)
        - filename (string)
        - heartbeat (string)
        - hostname (string)
        - id (string)
        - ip (string)
        - startedOn (string)
        - status (string)
        - success (boolean)
        - userId (string)

    .EXAMPLE
        New-DattoEDRExtensionResponseQueueDetailsReplaceOrCreate -Data @{} -WhatIf

        Shows the POST request to the /api/ExtensionResponseQueueDetails/replaceOrCreate endpoint without sending it

    .NOTES
        Endpoint : POST /api/ExtensionResponseQueueDetails/replaceOrCreate

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponseQueueDetail/New-DattoEDRExtensionResponseQueueDetailsReplaceOrCreate.html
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

        $ResourceUri = "/api/ExtensionResponseQueueDetails/replaceOrCreate"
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
