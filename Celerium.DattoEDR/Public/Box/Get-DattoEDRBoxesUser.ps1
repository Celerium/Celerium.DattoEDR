function Get-DattoEDRBoxesUser {
<#
    .SYNOPSIS
        Fetches belongsTo relation user

    .DESCRIPTION
        The Get-DattoEDRBoxesUser cmdlet invokes the GET method of the /api/Boxes/{id}/user endpoint (Fetches belongsTo relation user)

    .PARAMETER Id
        Box id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRBoxesUser -Id '1234567890'

        Returns the result of the /api/Boxes/{id}/user endpoint

    .NOTES
        Endpoint : GET /api/Boxes/{id}/user

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Box/Get-DattoEDRBoxesUser.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [bool]$Refresh
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Boxes/$([System.Uri]::EscapeDataString($Id))/user"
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
