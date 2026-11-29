function Get-DattoEDRReportsRenderByReportId {
<#
    .SYNOPSIS
        renders report

    .DESCRIPTION
        The Get-DattoEDRReportsRenderByReportId cmdlet invokes the GET method of the /api/Reports/render/{reportId} endpoint (renders report)

    .PARAMETER ReportId
        Defines the reportId value

    .EXAMPLE
        Get-DattoEDRReportsRenderByReportId -ReportId '1234567890'

        Returns the result of the /api/Reports/render/{reportId} endpoint

    .NOTES
        Endpoint : GET /api/Reports/render/{reportId}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Report/Get-DattoEDRReportsRenderByReportId.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('Id')]
        [ValidateNotNullOrEmpty()]
        [string]$ReportId
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Reports/render/$([System.Uri]::EscapeDataString($ReportId))"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'ReportId'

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
