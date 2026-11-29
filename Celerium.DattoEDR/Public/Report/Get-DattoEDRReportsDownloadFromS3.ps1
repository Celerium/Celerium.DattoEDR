function Get-DattoEDRReportsDownloadFromS3 {
<#
    .SYNOPSIS
        downloads CSV data for a report

    .DESCRIPTION
        The Get-DattoEDRReportsDownloadFromS3 cmdlet invokes the GET method of the /api/Reports/{id}/downloadFromS3 endpoint (downloads CSV data for a report)

    .PARAMETER Id
        Report id

    .EXAMPLE
        Get-DattoEDRReportsDownloadFromS3 -Id '1234567890'

        Returns the result of the /api/Reports/{id}/downloadFromS3 endpoint

    .NOTES
        Endpoint : GET /api/Reports/{id}/downloadFromS3

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Report/Get-DattoEDRReportsDownloadFromS3.html
#>

    [CmdletBinding()]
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

        $ResourceUri = "/api/Reports/$([System.Uri]::EscapeDataString($Id))/downloadFromS3"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-DattoEDRRequest @InvokeParams

    }

    end {}

}
