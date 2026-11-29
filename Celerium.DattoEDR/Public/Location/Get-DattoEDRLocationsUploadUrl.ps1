function Get-DattoEDRLocationsUploadUrl {
<#
    .SYNOPSIS
        Returns survey upload urls in an array

    .DESCRIPTION
        The Get-DattoEDRLocationsUploadUrl cmdlet invokes the GET method of the /api/Locations/uploadUrl endpoint (Returns survey upload urls in an array)

    .PARAMETER Filename
        Defines the filename value

    .PARAMETER Type
        Defines the type value

    .EXAMPLE
        Get-DattoEDRLocationsUploadUrl

        Returns the result of the /api/Locations/uploadUrl endpoint

    .NOTES
        Endpoint : GET /api/Locations/uploadUrl

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Location/Get-DattoEDRLocationsUploadUrl.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$Filename,

        [Parameter(Mandatory = $false)]
        [string]$Type
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Locations/uploadUrl"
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
