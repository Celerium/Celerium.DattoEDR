function New-DattoEDRQuarantinedFilesCreateDeleteFileJobs {
<#
    .SYNOPSIS
        creates agent jobs to delete quarantined files

    .DESCRIPTION
        The New-DattoEDRQuarantinedFilesCreateDeleteFileJobs cmdlet invokes the POST method of the /api/QuarantinedFiles/createDeleteFileJobs endpoint (creates agent jobs to delete quarantined files)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Where
        Defines the where value

    .EXAMPLE
        New-DattoEDRQuarantinedFilesCreateDeleteFileJobs -WhatIf

        Shows the POST request to the /api/QuarantinedFiles/createDeleteFileJobs endpoint without sending it

    .NOTES
        Endpoint : POST /api/QuarantinedFiles/createDeleteFileJobs

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/QuarantinedFile/New-DattoEDRQuarantinedFilesCreateDeleteFileJobs.html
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

        $ResourceUri = "/api/QuarantinedFiles/createDeleteFileJobs"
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
