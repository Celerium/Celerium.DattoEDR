function Get-DattoEDRAgentsCompatibilityByType {
<#
    .SYNOPSIS
        retrieves compatibility for agent by type

    .DESCRIPTION
        The Get-DattoEDRAgentsCompatibilityByType cmdlet invokes the GET method of the /api/Agents/compatibility/{type} endpoint (retrieves compatibility for agent by type)

    .PARAMETER Type
        rwd/rollback/dattoav

    .EXAMPLE
        Get-DattoEDRAgentsCompatibilityByType -Type 'Example'

        Returns the result of the /api/Agents/compatibility/{type} endpoint

    .NOTES
        Endpoint : GET /api/Agents/compatibility/{type}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Agent/Get-DattoEDRAgentsCompatibilityByType.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Type
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Agents/compatibility/$([System.Uri]::EscapeDataString($Type))"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Type'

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
