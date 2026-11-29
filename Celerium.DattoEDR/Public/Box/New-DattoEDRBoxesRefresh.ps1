function New-DattoEDRBoxesRefresh {
<#
    .SYNOPSIS
        Refreshes timebox data

    .DESCRIPTION
        The New-DattoEDRBoxesRefresh cmdlet invokes the POST method of the /api/Boxes/{id}/refresh endpoint (Refreshes timebox data)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Box id

    .EXAMPLE
        New-DattoEDRBoxesRefresh -Id '1234567890' -WhatIf

        Shows the POST request to the /api/Boxes/{id}/refresh endpoint without sending it

    .NOTES
        Endpoint : POST /api/Boxes/{id}/refresh

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Box/New-DattoEDRBoxesRefresh.html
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

        $ResourceUri = "/api/Boxes/$([System.Uri]::EscapeDataString($Id))/refresh"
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
