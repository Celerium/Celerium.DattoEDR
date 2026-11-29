function New-DattoEDRBoxProcessesAnalyze {
<#
    .SYNOPSIS
        Submits all files for advanced analysis that match the where condition up to a maximum of 100 files. Previously analyzed files will be excluded

    .DESCRIPTION
        The New-DattoEDRBoxProcessesAnalyze cmdlet invokes the POST method of the /api/BoxProcesses/analyze endpoint (Submits all files for advanced analysis that match the where condition up to a maximum of 100 files. Previously analyzed files will be excluded)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Where
        Criteria to select files
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDRBoxProcessesAnalyze -WhatIf

        Shows the POST request to the /api/BoxProcesses/analyze endpoint without sending it

    .NOTES
        Endpoint : POST /api/BoxProcesses/analyze

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxProcess/New-DattoEDRBoxProcessesAnalyze.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/BoxProcesses/analyze"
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
