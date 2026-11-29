function Get-DattoEDRUsersMetadata {
<#
    .SYNOPSIS
        Fetch user metadata

    .DESCRIPTION
        The Get-DattoEDRUsersMetadata cmdlet invokes the GET method of the /api/users/{id}/metadata endpoint (Fetch user metadata)

    .PARAMETER Id
        UserIdentity id

    .EXAMPLE
        Get-DattoEDRUsersMetadata -Id '1234567890'

        Returns the result of the /api/users/{id}/metadata endpoint

    .NOTES
        Endpoint : GET /api/users/{id}/metadata

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Get-DattoEDRUsersMetadata.html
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

        $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/metadata"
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
