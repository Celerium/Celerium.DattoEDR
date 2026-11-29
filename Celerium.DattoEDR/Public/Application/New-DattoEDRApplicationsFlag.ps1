function New-DattoEDRApplicationsFlag {
<#
    .SYNOPSIS
        Sets flag for model

    .DESCRIPTION
        The New-DattoEDRApplicationsFlag cmdlet invokes the POST method of the /api/Applications/{applicationId}/flag endpoint (Sets flag for model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER ApplicationId
        Defines the applicationId value

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - flagId (string)

    .EXAMPLE
        New-DattoEDRApplicationsFlag -ApplicationId '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/Applications/{applicationId}/flag endpoint without sending it

    .NOTES
        Endpoint : POST /api/Applications/{applicationId}/flag

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Application/New-DattoEDRApplicationsFlag.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('Id')]
        [ValidateNotNullOrEmpty()]
        [string]$ApplicationId,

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

        $ResourceUri = "/api/Applications/$([System.Uri]::EscapeDataString($ApplicationId))/flag"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'ApplicationId', 'Data'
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
