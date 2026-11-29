function Get-DattoEDRTargetsArchiveAgentsCount {
<#
    .SYNOPSIS
        Counts agents of TargetArchive

    .DESCRIPTION
        The Get-DattoEDRTargetsArchiveAgentsCount cmdlet invokes the GET method of the /api/TargetsArchive/{id}/agents/count endpoint (Counts agents of TargetArchive)

    .PARAMETER Id
        TargetArchive id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRTargetsArchiveAgentsCount -Id '1234567890'

        Returns the result of the /api/TargetsArchive/{id}/agents/count endpoint

    .NOTES
        Endpoint : GET /api/TargetsArchive/{id}/agents/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/TargetArchive/Get-DattoEDRTargetsArchiveAgentsCount.html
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

        $ResourceUri = "/api/TargetsArchive/$([System.Uri]::EscapeDataString($Id))/agents/count"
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
