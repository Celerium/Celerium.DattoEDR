function Get-DattoEDRUserTasksActive {
<#
    .SYNOPSIS
        Fetches active tasks for all users

    .DESCRIPTION
        The Get-DattoEDRUserTasksActive cmdlet invokes the GET method of the /api/UserTasks/active endpoint (Fetches active tasks for all users)

    .EXAMPLE
        Get-DattoEDRUserTasksActive

        Returns the result of the /api/UserTasks/active endpoint

    .NOTES
        Endpoint : GET /api/UserTasks/active

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserTask/Get-DattoEDRUserTasksActive.html
#>

    [CmdletBinding()]
    param (

    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/UserTasks/active"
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
