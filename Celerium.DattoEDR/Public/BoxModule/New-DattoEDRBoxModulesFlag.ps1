function New-DattoEDRBoxModulesFlag {
<#
    .SYNOPSIS
        Flags all files that match the supplied where condition

    .DESCRIPTION
        The New-DattoEDRBoxModulesFlag cmdlet invokes the POST method of the /api/BoxModules/flag endpoint (Flags all files that match the supplied where condition)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER FlagId
        The flag id to apply

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDRBoxModulesFlag -WhatIf

        Shows the POST request to the /api/BoxModules/flag endpoint without sending it

    .NOTES
        Endpoint : POST /api/BoxModules/flag

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxModule/New-DattoEDRBoxModulesFlag.html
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

        $ResourceUri = "/api/BoxModules/flag"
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
