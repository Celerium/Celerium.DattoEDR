function Get-DattoEDRBoxAccountsCommentsCount {
<#
    .SYNOPSIS
        Counts comments of BoxAccount

    .DESCRIPTION
        The Get-DattoEDRBoxAccountsCommentsCount cmdlet invokes the GET method of the /api/BoxAccounts/{id}/comments/count endpoint (Counts comments of BoxAccount)

    .PARAMETER Id
        BoxAccount id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRBoxAccountsCommentsCount -Id '1234567890'

        Returns the result of the /api/BoxAccounts/{id}/comments/count endpoint

    .NOTES
        Endpoint : GET /api/BoxAccounts/{id}/comments/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxAccount/Get-DattoEDRBoxAccountsCommentsCount.html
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

        $ResourceUri = "/api/BoxAccounts/$([System.Uri]::EscapeDataString($Id))/comments/count"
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
