function Get-DattoEDRRulesActionsCount {
<#
    .SYNOPSIS
        Counts actions of Rule

    .DESCRIPTION
        The Get-DattoEDRRulesActionsCount cmdlet invokes the GET method of the /api/Rules/{id}/actions/count endpoint (Counts actions of Rule)

    .PARAMETER Id
        Rule id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRRulesActionsCount -Id '1234567890'

        Returns the result of the /api/Rules/{id}/actions/count endpoint

    .NOTES
        Endpoint : GET /api/Rules/{id}/actions/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Rule/Get-DattoEDRRulesActionsCount.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Rules/$([System.Uri]::EscapeDataString($Id))/actions/count"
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
