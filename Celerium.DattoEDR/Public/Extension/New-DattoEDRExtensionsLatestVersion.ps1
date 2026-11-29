function New-DattoEDRExtensionsLatestVersion {
<#
    .SYNOPSIS
        gets the latest version for an extension

    .DESCRIPTION
        The New-DattoEDRExtensionsLatestVersion cmdlet invokes the POST method of the /api/Extensions/{id}/latestVersion endpoint (gets the latest version for an extension)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Extension id

    .EXAMPLE
        New-DattoEDRExtensionsLatestVersion -Id '1234567890' -WhatIf

        Shows the POST request to the /api/Extensions/{id}/latestVersion endpoint without sending it

    .NOTES
        Endpoint : POST /api/Extensions/{id}/latestVersion

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Extension/New-DattoEDRExtensionsLatestVersion.html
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

        $ResourceUri = "/api/Extensions/$([System.Uri]::EscapeDataString($Id))/latestVersion"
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
