function New-DattoEDRAlertsArchiveResponse {
<#
    .SYNOPSIS
        Creates a new instance in response of this model

    .DESCRIPTION
        The New-DattoEDRAlertsArchiveResponse cmdlet invokes the POST method of the /api/AlertsArchive/{id}/response endpoint (Creates a new instance in response of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        AlertArchive id

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - alertId (string)
        - args (object)
        - createdOn (string)
        - endedOn (string)
        - extensionId (string)
        - extensionVersionId (string)
        - hostId (string)
        - id (string)
        - name (string)
        - output (object)
        - outputString (string)
        - policyId (string)
        - startedOn (string)
        - status (string)
        - success (boolean)
        - userId (string)

    .EXAMPLE
        New-DattoEDRAlertsArchiveResponse -Id '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/AlertsArchive/{id}/response endpoint without sending it

    .NOTES
        Endpoint : POST /api/AlertsArchive/{id}/response

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertArchive/New-DattoEDRAlertsArchiveResponse.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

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

        $ResourceUri = "/api/AlertsArchive/$([System.Uri]::EscapeDataString($Id))/response"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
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
