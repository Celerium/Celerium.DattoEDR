function Get-DattoEDROrganizationsSyncByPlatform {
<#
    .SYNOPSIS
        Platform enum values: rmm, vsa

    .DESCRIPTION
        The Get-DattoEDROrganizationsSyncByPlatform cmdlet invokes the GET method of the /api/Organizations/sync/{platform} endpoint (Platform enum values: rmm, vsa)

    .PARAMETER Platform
        Defines the platform value

        Allowed values:
        'rmm', 'vsa'

    .EXAMPLE
        Get-DattoEDROrganizationsSyncByPlatform -Platform 'rmm'

        Returns the result of the /api/Organizations/sync/{platform} endpoint

    .NOTES
        Endpoint : GET /api/Organizations/sync/{platform}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Organization/Get-DattoEDROrganizationsSyncByPlatform.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateSet('rmm', 'vsa')]
        [string]$Platform
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Organizations/sync/$([System.Uri]::EscapeDataString($Platform))"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Platform'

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
