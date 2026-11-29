function New-DattoEDRBoxProcessesFlag {
<#
    .SYNOPSIS
        Flags all files that match the supplied where condition

    .DESCRIPTION
        The New-DattoEDRBoxProcessesFlag cmdlet invokes the POST method of the /api/BoxProcesses/flag endpoint (Flags all files that match the supplied where condition)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER FlagId
        The flag id to apply

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDRBoxProcessesFlag -WhatIf

        Shows the POST request to the /api/BoxProcesses/flag endpoint without sending it

    .NOTES
        Endpoint : POST /api/BoxProcesses/flag

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxProcess/New-DattoEDRBoxProcessesFlag.html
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

        $ResourceUri = "/api/BoxProcesses/flag"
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
