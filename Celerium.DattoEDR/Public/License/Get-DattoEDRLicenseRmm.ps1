function Get-DattoEDRLicenseRmm {
<#
    .SYNOPSIS
        Retrieves RMM metadata

    .DESCRIPTION
        The Get-DattoEDRLicenseRmm cmdlet invokes the GET method of the /api/License/rmm endpoint (Retrieves RMM metadata)

    .EXAMPLE
        Get-DattoEDRLicenseRmm

        Returns the result of the /api/License/rmm endpoint

    .NOTES
        Endpoint : GET /api/License/rmm

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/License/Get-DattoEDRLicenseRmm.html
#>

    [CmdletBinding()]
    param (

    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/License/rmm"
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
