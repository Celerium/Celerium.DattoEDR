function Get-DattoEDRUserTasksProgress {
<#
    .SYNOPSIS
        Gets progress of a task

    .DESCRIPTION
        The Get-DattoEDRUserTasksProgress cmdlet invokes the GET method of the /api/UserTasks/{id}/progress endpoint (Gets progress of a task)

    .PARAMETER Id
        UserTask id

    .EXAMPLE
        Get-DattoEDRUserTasksProgress -Id '1234567890'

        Returns the result of the /api/UserTasks/{id}/progress endpoint

    .NOTES
        Endpoint : GET /api/UserTasks/{id}/progress

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserTask/Get-DattoEDRUserTasksProgress.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/UserTasks/$([System.Uri]::EscapeDataString($Id))/progress"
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
