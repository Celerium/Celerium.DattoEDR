function New-DattoEDRUserTasksCancelAll {
<#
    .SYNOPSIS
        Cancels all tasks

    .DESCRIPTION
        The New-DattoEDRUserTasksCancelAll cmdlet invokes the POST method of the /api/UserTasks/cancelAll endpoint (Cancels all tasks)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        New-DattoEDRUserTasksCancelAll -WhatIf

        Shows the POST request to the /api/UserTasks/cancelAll endpoint without sending it

    .NOTES
        Endpoint : POST /api/UserTasks/cancelAll

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserTask/New-DattoEDRUserTasksCancelAll.html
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

        $ResourceUri = "/api/UserTasks/cancelAll"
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
