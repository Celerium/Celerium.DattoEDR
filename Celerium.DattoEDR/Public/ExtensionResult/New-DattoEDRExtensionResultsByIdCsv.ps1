function New-DattoEDRExtensionResultsByIdCsv {
<#
    .SYNOPSIS
        gets the csv version of an extension result

    .DESCRIPTION
        The New-DattoEDRExtensionResultsByIdCsv cmdlet invokes the POST method of the /api/ExtensionResults/{id}/csv endpoint (gets the csv version of an extension result)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        ExtensionResult id

    .EXAMPLE
        New-DattoEDRExtensionResultsByIdCsv -Id '1234567890' -WhatIf

        Shows the POST request to the /api/ExtensionResults/{id}/csv endpoint without sending it

    .NOTES
        Endpoint : POST /api/ExtensionResults/{id}/csv

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResult/New-DattoEDRExtensionResultsByIdCsv.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/ExtensionResults/$([System.Uri]::EscapeDataString($Id))/csv"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
