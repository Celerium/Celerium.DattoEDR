function Get-DattoEDRFileRepLocalsRetrieved {
<#
    .SYNOPSIS
        Checks if a file has been retrieved

    .DESCRIPTION
        The Get-DattoEDRFileRepLocalsRetrieved cmdlet invokes the GET method of the /api/FileRepLocals/{id}/retrieved endpoint (Checks if a file has been retrieved)

    .PARAMETER Id
        FileRepLocal id

    .EXAMPLE
        Get-DattoEDRFileRepLocalsRetrieved -Id '1234567890'

        Returns the result of the /api/FileRepLocals/{id}/retrieved endpoint

    .NOTES
        Endpoint : GET /api/FileRepLocals/{id}/retrieved

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/FileRepLocal/Get-DattoEDRFileRepLocalsRetrieved.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/FileRepLocals/$([System.Uri]::EscapeDataString($Id))/retrieved"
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
