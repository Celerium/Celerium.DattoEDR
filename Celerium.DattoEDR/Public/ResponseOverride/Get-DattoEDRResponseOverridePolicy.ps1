function Get-DattoEDRResponseOverridePolicy {
<#
    .SYNOPSIS
        Fetches belongsTo relation policy

    .DESCRIPTION
        The Get-DattoEDRResponseOverridePolicy cmdlet invokes the GET method of the /api/ResponseOverride/{id}/policy endpoint (Fetches belongsTo relation policy)

    .PARAMETER Id
        ResponseOverride id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRResponseOverridePolicy -Id '1234567890'

        Returns the result of the /api/ResponseOverride/{id}/policy endpoint

    .NOTES
        Endpoint : GET /api/ResponseOverride/{id}/policy

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/ResponseOverride/Get-DattoEDRResponseOverridePolicy.html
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

        $ResourceUri = "/api/ResponseOverride/$([System.Uri]::EscapeDataString($Id))/policy"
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
