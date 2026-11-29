function New-DattoEDRLocationsUploadCompleted {
<#
    .SYNOPSIS
        Signals a survey has been uploaded

    .DESCRIPTION
        The New-DattoEDRLocationsUploadCompleted cmdlet invokes the POST method of the /api/Locations/uploadCompleted endpoint (Signals a survey has been uploaded)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        New-DattoEDRLocationsUploadCompleted -WhatIf

        Shows the POST request to the /api/Locations/uploadCompleted endpoint without sending it

    .NOTES
        Endpoint : POST /api/Locations/uploadCompleted

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Location/New-DattoEDRLocationsUploadCompleted.html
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

        $ResourceUri = "/api/Locations/uploadCompleted"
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
