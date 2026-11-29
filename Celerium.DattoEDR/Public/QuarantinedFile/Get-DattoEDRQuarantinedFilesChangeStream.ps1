function Get-DattoEDRQuarantinedFilesChangeStream {
<#
    .SYNOPSIS
        Create a change stream

    .DESCRIPTION
        The Get-DattoEDRQuarantinedFilesChangeStream cmdlet invokes the GET method of the /api/QuarantinedFiles/change-stream endpoint (Create a change stream)

    .PARAMETER Options
        Defines the options value

    .EXAMPLE
        Get-DattoEDRQuarantinedFilesChangeStream

        Returns the result of the /api/QuarantinedFiles/change-stream endpoint

    .NOTES
        Endpoint : GET /api/QuarantinedFiles/change-stream

        This is a streaming endpoint that keeps the connection open and may not return

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/QuarantinedFile/Get-DattoEDRQuarantinedFilesChangeStream.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Options
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/QuarantinedFiles/change-stream"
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
