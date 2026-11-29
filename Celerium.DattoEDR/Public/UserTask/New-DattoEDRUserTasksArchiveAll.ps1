function New-DattoEDRUserTasksArchiveAll {
<#
    .SYNOPSIS
        Archives all tasks

    .DESCRIPTION
        The New-DattoEDRUserTasksArchiveAll cmdlet invokes the POST method of the /api/UserTasks/archiveAll endpoint (Archives all tasks)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        New-DattoEDRUserTasksArchiveAll -WhatIf

        Shows the POST request to the /api/UserTasks/archiveAll endpoint without sending it

    .NOTES
        Endpoint : POST /api/UserTasks/archiveAll

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserTask/New-DattoEDRUserTasksArchiveAll.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (

    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/UserTasks/archiveAll"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
