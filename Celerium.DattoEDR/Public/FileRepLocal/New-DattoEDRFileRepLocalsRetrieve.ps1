function New-DattoEDRFileRepLocalsRetrieve {
<#
    .SYNOPSIS
        Requests retrieval of the file from a recently scanned agent

    .DESCRIPTION
        The New-DattoEDRFileRepLocalsRetrieve cmdlet invokes the POST method of the /api/FileRepLocals/{id}/retrieve endpoint (Requests retrieval of the file from a recently scanned agent)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        FileRepLocal id

    .EXAMPLE
        New-DattoEDRFileRepLocalsRetrieve -Id '1234567890' -WhatIf

        Shows the POST request to the /api/FileRepLocals/{id}/retrieve endpoint without sending it

    .NOTES
        Endpoint : POST /api/FileRepLocals/{id}/retrieve

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/FileRepLocal/New-DattoEDRFileRepLocalsRetrieve.html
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

        $ResourceUri = "/api/FileRepLocals/$([System.Uri]::EscapeDataString($Id))/retrieve"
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
