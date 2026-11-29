function New-DattoEDRAvSubmissionsUploadCompleted {
<#
    .SYNOPSIS
        Signals an AV submission has been completed

    .DESCRIPTION
        The New-DattoEDRAvSubmissionsUploadCompleted cmdlet invokes the POST method of the /api/AvSubmissions/uploadCompleted endpoint (Signals an AV submission has been completed)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        New-DattoEDRAvSubmissionsUploadCompleted -WhatIf

        Shows the POST request to the /api/AvSubmissions/uploadCompleted endpoint without sending it

    .NOTES
        Endpoint : POST /api/AvSubmissions/uploadCompleted

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AvSubmission/New-DattoEDRAvSubmissionsUploadCompleted.html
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

        $ResourceUri = "/api/AvSubmissions/uploadCompleted"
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
