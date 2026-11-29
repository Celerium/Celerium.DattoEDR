function Get-DattoEDRRolesPrincipalsCount {
<#
    .SYNOPSIS
        Counts principals of role

    .DESCRIPTION
        The Get-DattoEDRRolesPrincipalsCount cmdlet invokes the GET method of the /api/roles/{id}/principals/count endpoint (Counts principals of role)

    .PARAMETER Id
        role id

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRRolesPrincipalsCount -Id '1234567890'

        Returns the result of the /api/roles/{id}/principals/count endpoint

    .NOTES
        Endpoint : GET /api/roles/{id}/principals/count

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Role/Get-DattoEDRRolesPrincipalsCount.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/roles/$([System.Uri]::EscapeDataString($Id))/principals/count"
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
