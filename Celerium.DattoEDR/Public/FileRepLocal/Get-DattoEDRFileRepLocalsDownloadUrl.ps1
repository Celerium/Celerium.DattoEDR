function Get-DattoEDRFileRepLocalsDownloadUrl {
<#
    .SYNOPSIS
        Returns a download url for the file

    .DESCRIPTION
        The Get-DattoEDRFileRepLocalsDownloadUrl cmdlet invokes the GET method of the /api/FileRepLocals/{id}/downloadUrl endpoint (Returns a download url for the file)

    .PARAMETER Id
        FileRepLocal id

    .PARAMETER Type
        Defines the type value

    .EXAMPLE
        Get-DattoEDRFileRepLocalsDownloadUrl -Id '1234567890'

        Returns the result of the /api/FileRepLocals/{id}/downloadUrl endpoint

    .NOTES
        Endpoint : GET /api/FileRepLocals/{id}/downloadUrl

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/FileRepLocal/Get-DattoEDRFileRepLocalsDownloadUrl.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [string]$Type
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/FileRepLocals/$([System.Uri]::EscapeDataString($Id))/downloadUrl"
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
