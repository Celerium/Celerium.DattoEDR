function Get-DattoEDRPsaConfigurationTicketStatus {
<#
    .SYNOPSIS
        Calls the GET method of the /api/PsaConfiguration/ticketStatus endpoint

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationTicketStatus cmdlet invokes the GET method of the /api/PsaConfiguration/ticketStatus endpoint (Calls the /api/PsaConfiguration/ticketStatus endpoint)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationTicketStatus

        Returns the result of the /api/PsaConfiguration/ticketStatus endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/ticketStatus

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationTicketStatus.html
#>

    [CmdletBinding()]
    param (

    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/PsaConfiguration/ticketStatus"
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
