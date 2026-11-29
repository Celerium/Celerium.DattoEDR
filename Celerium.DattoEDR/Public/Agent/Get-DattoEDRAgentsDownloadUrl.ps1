function Get-DattoEDRAgentsDownloadUrl {
<#
    .SYNOPSIS
        Returns a download url for the specified type and platform

    .DESCRIPTION
        The Get-DattoEDRAgentsDownloadUrl cmdlet invokes the GET method of the /api/Agents/downloadUrl endpoint (Returns a download url for the specified type and platform)

    .PARAMETER Extension
        Defines the extension value

    .PARAMETER NativeHostPlatform
        Defines the nativeHostPlatform value

    .PARAMETER PackageVersion
        Defines the packageVersion value

    .PARAMETER Platform
        Defines the platform value

    .PARAMETER Source
        Defines the source value

    .PARAMETER Type
        Defines the type value

    .EXAMPLE
        Get-DattoEDRAgentsDownloadUrl

        Returns the result of the /api/Agents/downloadUrl endpoint

    .NOTES
        Endpoint : GET /api/Agents/downloadUrl

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsDownloadUrl.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$Extension,

        [Parameter(Mandatory = $false)]
        [string]$NativeHostPlatform,

        [Parameter(Mandatory = $false)]
        [string]$PackageVersion,

        [Parameter(Mandatory = $false)]
        [string]$Platform,

        [Parameter(Mandatory = $false)]
        [string]$Source,

        [Parameter(Mandatory = $false)]
        [string]$Type
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Agents/downloadUrl"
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
