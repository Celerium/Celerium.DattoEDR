function New-DattoEDRQuarantinedFilesCreateRestoreFileJobs {
<#
    .SYNOPSIS
        creates agent jobs to restore quarantined files

    .DESCRIPTION
        The New-DattoEDRQuarantinedFilesCreateRestoreFileJobs cmdlet invokes the POST method of the /api/QuarantinedFiles/createRestoreFileJobs endpoint (creates agent jobs to restore quarantined files)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Where
        Defines the where value

    .EXAMPLE
        New-DattoEDRQuarantinedFilesCreateRestoreFileJobs -WhatIf

        Shows the POST request to the /api/QuarantinedFiles/createRestoreFileJobs endpoint without sending it

    .NOTES
        Endpoint : POST /api/QuarantinedFiles/createRestoreFileJobs

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/QuarantinedFile/New-DattoEDRQuarantinedFilesCreateRestoreFileJobs.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/QuarantinedFiles/createRestoreFileJobs"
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
