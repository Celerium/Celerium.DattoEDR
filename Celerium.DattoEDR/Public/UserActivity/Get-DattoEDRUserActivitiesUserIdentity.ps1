function Get-DattoEDRUserActivitiesUserIdentity {
<#
    .SYNOPSIS
        Fetches belongsTo relation userIdentity

    .DESCRIPTION
        The Get-DattoEDRUserActivitiesUserIdentity cmdlet invokes the GET method of the /api/UserActivities/{id}/userIdentity endpoint (Fetches belongsTo relation userIdentity)

    .PARAMETER Id
        UserActivity id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRUserActivitiesUserIdentity -Id '1234567890'

        Returns the result of the /api/UserActivities/{id}/userIdentity endpoint

    .NOTES
        Endpoint : GET /api/UserActivities/{id}/userIdentity

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserActivity/Get-DattoEDRUserActivitiesUserIdentity.html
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

        $ResourceUri = "/api/UserActivities/$([System.Uri]::EscapeDataString($Id))/userIdentity"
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
