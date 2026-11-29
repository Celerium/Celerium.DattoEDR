function Get-DattoEDRAgentsDownload {
<#
    .SYNOPSIS
        404 - REMOVED

    .DESCRIPTION
        The Get-DattoEDRAgentsDownload cmdlet invokes the GET method of the /api/Agents/download endpoint (404 - REMOVED)

    .EXAMPLE
        Get-DattoEDRAgentsDownload

        Returns the result of the /api/Agents/download endpoint

    .NOTES
        Endpoint : GET /api/Agents/download

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsDownload.html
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

        $ResourceUri = "/api/Agents/download"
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
