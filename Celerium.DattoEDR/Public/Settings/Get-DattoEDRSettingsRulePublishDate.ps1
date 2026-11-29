function Get-DattoEDRSettingsRulePublishDate {
<#
    .SYNOPSIS
        retrieves the timestamp for when rules were last published

    .DESCRIPTION
        The Get-DattoEDRSettingsRulePublishDate cmdlet invokes the GET method of the /api/Settings/getRulePublishDate endpoint (retrieves the timestamp for when rules were last published)

    .EXAMPLE
        Get-DattoEDRSettingsRulePublishDate

        Returns the result of the /api/Settings/getRulePublishDate endpoint

    .NOTES
        Endpoint : GET /api/Settings/getRulePublishDate

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsRulePublishDate.html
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

        $ResourceUri = "/api/Settings/getRulePublishDate"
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
