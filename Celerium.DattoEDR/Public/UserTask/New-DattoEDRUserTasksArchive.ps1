function New-DattoEDRUserTasksArchive {
<#
    .SYNOPSIS
        Archives a task

    .DESCRIPTION
        The New-DattoEDRUserTasksArchive cmdlet invokes the POST method of the /api/UserTasks/{id}/archive endpoint (Archives a task)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        UserTask id

    .EXAMPLE
        New-DattoEDRUserTasksArchive -Id '1234567890' -WhatIf

        Shows the POST request to the /api/UserTasks/{id}/archive endpoint without sending it

    .NOTES
        Endpoint : POST /api/UserTasks/{id}/archive

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserTask/New-DattoEDRUserTasksArchive.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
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

        $ResourceUri = "/api/UserTasks/$([System.Uri]::EscapeDataString($Id))/archive"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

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
