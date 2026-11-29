function Get-DattoEDRUserActivitiesActivity {
<#
    .SYNOPSIS
        gets user activity

    .DESCRIPTION
        The Get-DattoEDRUserActivitiesActivity cmdlet invokes the GET method of the /api/UserActivities/activity endpoint (gets user activity)

    .PARAMETER Filter
        Defines the filter value

    .EXAMPLE
        Get-DattoEDRUserActivitiesActivity

        Returns the result of the /api/UserActivities/activity endpoint

    .EXAMPLE
        Get-DattoEDRUserActivitiesActivity -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/UserActivities/activity endpoint

    .NOTES
        Endpoint : GET /api/UserActivities/activity

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserActivity/Get-DattoEDRUserActivitiesActivity.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Filter
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/UserActivities/activity"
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
