function Get-DattoEDRAvSubmissionsUploadUrl {
<#
    .SYNOPSIS
        Returns a file upload url

    .DESCRIPTION
        The Get-DattoEDRAvSubmissionsUploadUrl cmdlet invokes the GET method of the /api/AvSubmissions/uploadUrl endpoint (Returns a file upload url)

    .PARAMETER ExternalID
        Defines the externalID value

    .PARAMETER Filename
        Defines the filename value

    .EXAMPLE
        Get-DattoEDRAvSubmissionsUploadUrl

        Returns the result of the /api/AvSubmissions/uploadUrl endpoint

    .NOTES
        Endpoint : GET /api/AvSubmissions/uploadUrl

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/AvSubmission/Get-DattoEDRAvSubmissionsUploadUrl.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$ExternalID,

        [Parameter(Mandatory = $false)]
        [string]$Filename
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/AvSubmissions/uploadUrl"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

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
