function Get-DattoEDRBmsConfigurationSummaryByAccountTypeName {
<#
    .SYNOPSIS
        Calls the GET method of the /api/BmsConfiguration/summaryByAccountTypeName endpoint

    .DESCRIPTION
        The Get-DattoEDRBmsConfigurationSummaryByAccountTypeName cmdlet invokes the GET method of the /api/BmsConfiguration/summaryByAccountTypeName endpoint (Calls the /api/BmsConfiguration/summaryByAccountTypeName endpoint)

    .PARAMETER AccountTypeName
        Defines the accountTypeName value

    .EXAMPLE
        Get-DattoEDRBmsConfigurationSummaryByAccountTypeName -AccountTypeName 'Example'

        Returns the result of the /api/BmsConfiguration/summaryByAccountTypeName endpoint

    .NOTES
        Endpoint : GET /api/BmsConfiguration/summaryByAccountTypeName

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BmsConfiguration/Get-DattoEDRBmsConfigurationSummaryByAccountTypeName.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$AccountTypeName
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/BmsConfiguration/summaryByAccountTypeName"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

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
