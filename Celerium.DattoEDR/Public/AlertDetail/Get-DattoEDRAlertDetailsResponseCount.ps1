function Get-DattoEDRAlertDetailsResponseCount {
<#
    .SYNOPSIS
        Counts response of AlertDetail

    .DESCRIPTION
        The Get-DattoEDRAlertDetailsResponseCount cmdlet invokes the GET method of the /api/AlertDetails/{id}/response/count endpoint (Counts response of AlertDetail)

    .PARAMETER Id
        AlertDetail id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRAlertDetailsResponseCount -Id '1234567890'

        Returns the result of the /api/AlertDetails/{id}/response/count endpoint

    .NOTES
        Endpoint : GET /api/AlertDetails/{id}/response/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AlertDetail/Get-DattoEDRAlertDetailsResponseCount.html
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

        $ResourceUri = "/api/AlertDetails/$([System.Uri]::EscapeDataString($Id))/response/count"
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
