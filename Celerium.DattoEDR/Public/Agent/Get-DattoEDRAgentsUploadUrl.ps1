function Get-DattoEDRAgentsUploadUrl {
<#
    .SYNOPSIS
        Returns upload urls in an array

    .DESCRIPTION
        The Get-DattoEDRAgentsUploadUrl cmdlet invokes the GET method of the /api/Agents/uploadUrl endpoint (Returns upload urls in an array)

    .EXAMPLE
        Get-DattoEDRAgentsUploadUrl

        Returns the result of the /api/Agents/uploadUrl endpoint

    .NOTES
        Endpoint : GET /api/Agents/uploadUrl

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsUploadUrl.html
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

        $ResourceUri = "/api/Agents/uploadUrl"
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
