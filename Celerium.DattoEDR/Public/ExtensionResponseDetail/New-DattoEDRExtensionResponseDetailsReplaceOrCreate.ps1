function New-DattoEDRExtensionResponseDetailsReplaceOrCreate {
<#
    .SYNOPSIS
        Replace an existing model instance or insert a new one into the data source

    .DESCRIPTION
        The New-DattoEDRExtensionResponseDetailsReplaceOrCreate cmdlet invokes the POST method of the /api/ExtensionResponseDetails/replaceOrCreate endpoint (Replace an existing model instance or insert a new one into the data source)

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

    .EXAMPLE
        New-DattoEDRExtensionResponseDetailsReplaceOrCreate -Data @{} -WhatIf

        Shows the POST request to the /api/ExtensionResponseDetails/replaceOrCreate endpoint without sending it

    .NOTES
        Endpoint : POST /api/ExtensionResponseDetails/replaceOrCreate

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponseDetail/New-DattoEDRExtensionResponseDetailsReplaceOrCreate.html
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

        $ResourceUri = "/api/ExtensionResponseDetails/replaceOrCreate"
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
