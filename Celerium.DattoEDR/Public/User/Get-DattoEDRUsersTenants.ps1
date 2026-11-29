function Get-DattoEDRUsersTenants {
<#
    .SYNOPSIS
        Fetch tenants

    .DESCRIPTION
        The Get-DattoEDRUsersTenants cmdlet invokes the GET method of the /api/users/{id}/tenants endpoint (Fetch tenants)

    .PARAMETER Id
        UserIdentity id

    .EXAMPLE
        Get-DattoEDRUsersTenants -Id '1234567890'

        Returns the result of the /api/users/{id}/tenants endpoint

    .NOTES
        Endpoint : GET /api/users/{id}/tenants

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Get-DattoEDRUsersTenants.html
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

        $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/tenants"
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
