function Get-DattoEDRBoxHostsCommentsCount {
<#
    .SYNOPSIS
        Counts comments of BoxHost

    .DESCRIPTION
        The Get-DattoEDRBoxHostsCommentsCount cmdlet invokes the GET method of the /api/BoxHosts/{id}/comments/count endpoint (Counts comments of BoxHost)

    .PARAMETER Id
        BoxHost id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRBoxHostsCommentsCount -Id '1234567890'

        Returns the result of the /api/BoxHosts/{id}/comments/count endpoint

    .NOTES
        Endpoint : GET /api/BoxHosts/{id}/comments/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxHost/Get-DattoEDRBoxHostsCommentsCount.html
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

        $ResourceUri = "/api/BoxHosts/$([System.Uri]::EscapeDataString($Id))/comments/count"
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
