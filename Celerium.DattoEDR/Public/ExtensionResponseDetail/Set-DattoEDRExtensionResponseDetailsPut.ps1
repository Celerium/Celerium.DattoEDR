function Set-DattoEDRExtensionResponseDetailsPut {
<#
    .SYNOPSIS
        Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

    .DESCRIPTION
        Parameter set [ List ] - The Set-DattoEDRExtensionResponseDetailsPut cmdlet invokes the PUT method of the /api/ExtensionResponseDetails endpoint (Replace an existing model instance or insert a new one into the data source)

        Parameter set [ ById ] - The Set-DattoEDRExtensionResponseDetailsPut cmdlet invokes the PUT method of the /api/ExtensionResponseDetails/{id} endpoint (Replace attributes for a model instance and persist it into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

        Body properties:
        - alertId (string)
        - args (object)
        - createdOn (string)
        - email (string)
        - endedOn (string)
        - extensionId (string)
        - extensionName (string)
        - extensionVersionId (string)
        - filename (string)
        - hostId (string)
        - hostname (string)
        - id (string)
        - ip (string)
        - name (string)
        - output (object)
        - outputString (string)
        - policyId (string)
        - policyName (string)
        - responseName (string)
        - startedOn (string)
        - status (string)
        - success (boolean)
        - userId (string)

    .PARAMETER Id
        Model id

    .EXAMPLE
        Set-DattoEDRExtensionResponseDetailsPut -Data @{} -WhatIf

        Shows the PUT request to the /api/ExtensionResponseDetails endpoint without sending it

    .EXAMPLE
        Set-DattoEDRExtensionResponseDetailsPut -Id '1234567890' -Data @{} -WhatIf

        Shows the PUT request to the /api/ExtensionResponseDetails/{id} endpoint without sending it

    .NOTES
        Endpoint : PUT /api/ExtensionResponseDetails
        Endpoint : PUT /api/ExtensionResponseDetails/{id}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponseDetail/Set-DattoEDRExtensionResponseDetailsPut.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-DattoEDRExtensionResponseDetailsByIdPut')]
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
                $ResourceUri = "/api/ExtensionResponseDetails/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
            default {
                $ResourceUri = "/api/ExtensionResponseDetails"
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
