function Get-DattoEDRTargetsAgentsCount {
<#
    .SYNOPSIS
        Counts agents of Target

    .DESCRIPTION
        The Get-DattoEDRTargetsAgentsCount cmdlet invokes the GET method of the /api/Targets/{id}/agents/count endpoint (Counts agents of Target)

    .PARAMETER Id
        Target id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRTargetsAgentsCount -Id '1234567890'

        Returns the result of the /api/Targets/{id}/agents/count endpoint

    .NOTES
        Endpoint : GET /api/Targets/{id}/agents/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Target/Get-DattoEDRTargetsAgentsCount.html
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

        $ResourceUri = "/api/Targets/$([System.Uri]::EscapeDataString($Id))/agents/count"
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
