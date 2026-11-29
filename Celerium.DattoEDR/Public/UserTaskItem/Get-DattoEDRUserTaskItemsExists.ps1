function Get-DattoEDRUserTaskItemsExists {
<#
    .SYNOPSIS
        Check whether a model instance exists in the data source

    .DESCRIPTION
        The Get-DattoEDRUserTaskItemsExists cmdlet invokes the GET method of the /api/UserTaskItems/{id}/exists endpoint (Check whether a model instance exists in the data source)

    .PARAMETER Id
        Model id

    .EXAMPLE
        Get-DattoEDRUserTaskItemsExists -Id '1234567890'

        Returns the result of the /api/UserTaskItems/{id}/exists endpoint

    .NOTES
        Endpoint : GET /api/UserTaskItems/{id}/exists

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserTaskItem/Get-DattoEDRUserTaskItemsExists.html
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

        $ResourceUri = "/api/UserTaskItems/$([System.Uri]::EscapeDataString($Id))/exists"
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
