function Get-DattoEDRRollbackFromAlertTrackingsExists {
<#
    .SYNOPSIS
        Check whether a model instance exists in the data source

    .DESCRIPTION
        The Get-DattoEDRRollbackFromAlertTrackingsExists cmdlet invokes the GET method of the /api/RollbackFromAlertTrackings/{id}/exists endpoint (Check whether a model instance exists in the data source)

    .PARAMETER Id
        Model id

    .EXAMPLE
        Get-DattoEDRRollbackFromAlertTrackingsExists -Id '1234567890'

        Returns the result of the /api/RollbackFromAlertTrackings/{id}/exists endpoint

    .NOTES
        Endpoint : GET /api/RollbackFromAlertTrackings/{id}/exists

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RollbackFromAlertTracking/Get-DattoEDRRollbackFromAlertTrackingsExists.html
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

        $ResourceUri = "/api/RollbackFromAlertTrackings/$([System.Uri]::EscapeDataString($Id))/exists"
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
