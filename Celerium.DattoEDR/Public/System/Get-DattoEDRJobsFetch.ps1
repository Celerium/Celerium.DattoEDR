function Get-DattoEDRJobsFetch {
<#
    .SYNOPSIS
        Fetches a job by name

    .DESCRIPTION
        The Get-DattoEDRJobsFetch cmdlet invokes the GET method of the /api/Jobs/fetch endpoint (Fetches a job by name)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Batch
        (optional) number of jobs to fetch

    .PARAMETER Name
        name of job

    .EXAMPLE
        Get-DattoEDRJobsFetch -WhatIf

        Shows the GET request to the /api/Jobs/fetch endpoint without sending it

    .NOTES
        Endpoint : GET /api/Jobs/fetch

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/System/Get-DattoEDRJobsFetch.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $false)]
        [double]$Batch,

        [Parameter(Mandatory = $false)]
        [string]$Name
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Jobs/fetch"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Destructive = $true
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (GET)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
