function Set-DattoEDRExtensionResponseQueueDetailsPut {
<#
    .SYNOPSIS
        Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

    .DESCRIPTION
        Parameter set [ List ] - The Set-DattoEDRExtensionResponseQueueDetailsPut cmdlet invokes the PUT method of the /api/ExtensionResponseQueueDetails endpoint (Replace an existing model instance or insert a new one into the data source)

        Parameter set [ ById ] - The Set-DattoEDRExtensionResponseQueueDetailsPut cmdlet invokes the PUT method of the /api/ExtensionResponseQueueDetails/{id} endpoint (Replace attributes for a model instance and persist it into the data source)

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

    .PARAMETER Id
        Model id

    .EXAMPLE
        Set-DattoEDRExtensionResponseQueueDetailsPut -Data @{} -WhatIf

        Shows the PUT request to the /api/ExtensionResponseQueueDetails endpoint without sending it

    .EXAMPLE
        Set-DattoEDRExtensionResponseQueueDetailsPut -Id '1234567890' -Data @{} -WhatIf

        Shows the PUT request to the /api/ExtensionResponseQueueDetails/{id} endpoint without sending it

    .NOTES
        Endpoint : PUT /api/ExtensionResponseQueueDetails
        Endpoint : PUT /api/ExtensionResponseQueueDetails/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponseQueueDetail/Set-DattoEDRExtensionResponseQueueDetailsPut.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-DattoEDRExtensionResponseQueueDetailsByIdPut')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, ParameterSetName = 'List')]
        [Parameter(Mandatory = $true, ParameterSetName = 'ById')]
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
                $ResourceUri = "/api/ExtensionResponseQueueDetails/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
            default {
                $ResourceUri = "/api/ExtensionResponseQueueDetails"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
        }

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
