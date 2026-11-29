function New-DattoEDRExtensionsVersions {
<#
    .SYNOPSIS
        Creates a new instance in versions of this model

    .DESCRIPTION
        The New-DattoEDRExtensionsVersions cmdlet invokes the POST method of the /api/Extensions/{id}/versions endpoint (Creates a new instance in versions of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Extension id

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - body (string)
        - createdBy (string)
        - createdOn (string)
        - extensionId (string)
        - id (string)
        - sha256 (string)

    .EXAMPLE
        New-DattoEDRExtensionsVersions -Id '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/Extensions/{id}/versions endpoint without sending it

    .NOTES
        Endpoint : POST /api/Extensions/{id}/versions

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Extension/New-DattoEDRExtensionsVersions.html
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

        $ResourceUri = "/api/Extensions/$([System.Uri]::EscapeDataString($Id))/versions"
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
