function New-DattoEDRRollbackFromAlertTrackingsReplace {
<#
    .SYNOPSIS
        Replace attributes for a model instance and persist it into the data source

    .DESCRIPTION
        The New-DattoEDRRollbackFromAlertTrackingsReplace cmdlet invokes the POST method of the /api/RollbackFromAlertTrackings/{id}/replace endpoint (Replace attributes for a model instance and persist it into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Model id

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

        Body properties:
        - agentId (string)
        - alertId (string)
        - alertTimeFileTime (string)
        - authenticator (string)
        - createdOn (string)
        - errorCode (number)
        - executedOn (string)
        - filePath (string)
        - id (string)
        - mode (string)
        - result (object)
        - userId (string)

    .EXAMPLE
        New-DattoEDRRollbackFromAlertTrackingsReplace -Id '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/RollbackFromAlertTrackings/{id}/replace endpoint without sending it

    .NOTES
        Endpoint : POST /api/RollbackFromAlertTrackings/{id}/replace

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RollbackFromAlertTracking/New-DattoEDRRollbackFromAlertTrackingsReplace.html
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

        $ResourceUri = "/api/RollbackFromAlertTrackings/$([System.Uri]::EscapeDataString($Id))/replace"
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
