function Get-DattoEDRAgentJobsExists {
<#
    .SYNOPSIS
        Check whether a model instance exists in the data source

    .DESCRIPTION
        The Get-DattoEDRAgentJobsExists cmdlet invokes the GET method of the /api/AgentJobs/{id}/exists endpoint (Check whether a model instance exists in the data source)

    .PARAMETER Id
        Model id

    .EXAMPLE
        Get-DattoEDRAgentJobsExists -Id '1234567890'

        Returns the result of the /api/AgentJobs/{id}/exists endpoint

    .NOTES
        Endpoint : GET /api/AgentJobs/{id}/exists

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AgentJob/Get-DattoEDRAgentJobsExists.html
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

        $ResourceUri = "/api/AgentJobs/$([System.Uri]::EscapeDataString($Id))/exists"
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
