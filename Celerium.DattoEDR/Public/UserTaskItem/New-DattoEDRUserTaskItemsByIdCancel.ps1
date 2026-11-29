function New-DattoEDRUserTaskItemsByIdCancel {
<#
    .SYNOPSIS
        Cancels a task item

    .DESCRIPTION
        The New-DattoEDRUserTaskItemsByIdCancel cmdlet invokes the POST method of the /api/UserTaskItems/{id}/cancel endpoint (Cancels a task item)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        UserTaskItem id

    .EXAMPLE
        New-DattoEDRUserTaskItemsByIdCancel -Id '1234567890' -WhatIf

        Shows the POST request to the /api/UserTaskItems/{id}/cancel endpoint without sending it

    .NOTES
        Endpoint : POST /api/UserTaskItems/{id}/cancel

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserTaskItem/New-DattoEDRUserTaskItemsByIdCancel.html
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

        $ResourceUri = "/api/UserTaskItems/$([System.Uri]::EscapeDataString($Id))/cancel"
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
