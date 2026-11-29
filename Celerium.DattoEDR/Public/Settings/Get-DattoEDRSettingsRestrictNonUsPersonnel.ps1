function Get-DattoEDRSettingsRestrictNonUsPersonnel {
<#
    .SYNOPSIS
        retrieves RestrictNonUsPersonnel setting

    .DESCRIPTION
        The Get-DattoEDRSettingsRestrictNonUsPersonnel cmdlet invokes the GET method of the /api/Settings/getRestrictNonUsPersonnel endpoint (retrieves RestrictNonUsPersonnel setting)

    .EXAMPLE
        Get-DattoEDRSettingsRestrictNonUsPersonnel

        Returns the result of the /api/Settings/getRestrictNonUsPersonnel endpoint

    .NOTES
        Endpoint : GET /api/Settings/getRestrictNonUsPersonnel

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsRestrictNonUsPersonnel.html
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

        $ResourceUri = "/api/Settings/getRestrictNonUsPersonnel"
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
