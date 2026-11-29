function Get-DattoEDRAuthenticationK1GroupMappings {
<#
    .SYNOPSIS
        returns k1 group mappings

    .DESCRIPTION
        The Get-DattoEDRAuthenticationK1GroupMappings cmdlet invokes the GET method of the /api/Authentication/k1GroupMappings endpoint (returns k1 group mappings)

    .EXAMPLE
        Get-DattoEDRAuthenticationK1GroupMappings

        Returns the result of the /api/Authentication/k1GroupMappings endpoint

    .NOTES
        Endpoint : GET /api/Authentication/k1GroupMappings

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Authentication/Get-DattoEDRAuthenticationK1GroupMappings.html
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

        $ResourceUri = "/api/Authentication/k1GroupMappings"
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
