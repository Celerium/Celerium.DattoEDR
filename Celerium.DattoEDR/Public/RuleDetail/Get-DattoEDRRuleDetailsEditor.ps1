function Get-DattoEDRRuleDetailsEditor {
<#
    .SYNOPSIS
        Fetches belongsTo relation editor

    .DESCRIPTION
        The Get-DattoEDRRuleDetailsEditor cmdlet invokes the GET method of the /api/RuleDetails/{id}/editor endpoint (Fetches belongsTo relation editor)

    .PARAMETER Id
        RuleDetail id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRRuleDetailsEditor -Id '1234567890'

        Returns the result of the /api/RuleDetails/{id}/editor endpoint

    .NOTES
        Endpoint : GET /api/RuleDetails/{id}/editor

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RuleDetail/Get-DattoEDRRuleDetailsEditor.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [bool]$Refresh
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/RuleDetails/$([System.Uri]::EscapeDataString($Id))/editor"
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
