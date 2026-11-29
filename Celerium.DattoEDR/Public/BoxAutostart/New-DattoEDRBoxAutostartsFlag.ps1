function New-DattoEDRBoxAutostartsFlag {
<#
    .SYNOPSIS
        Flags all files that match the supplied where condition

    .DESCRIPTION
        The New-DattoEDRBoxAutostartsFlag cmdlet invokes the POST method of the /api/BoxAutostarts/flag endpoint (Flags all files that match the supplied where condition)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER FlagId
        The flag id to apply

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDRBoxAutostartsFlag -WhatIf

        Shows the POST request to the /api/BoxAutostarts/flag endpoint without sending it

    .NOTES
        Endpoint : POST /api/BoxAutostarts/flag

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxAutostart/New-DattoEDRBoxAutostartsFlag.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$FlagId,

        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/BoxAutostarts/flag"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
