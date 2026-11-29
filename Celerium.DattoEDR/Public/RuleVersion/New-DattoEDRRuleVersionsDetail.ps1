function New-DattoEDRRuleVersionsDetail {
<#
    .SYNOPSIS
        gets the latest version for a rule

    .DESCRIPTION
        The New-DattoEDRRuleVersionsDetail cmdlet invokes the POST method of the /api/RuleVersions/{id}/detail endpoint (gets the latest version for a rule)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        RuleVersion id

    .EXAMPLE
        New-DattoEDRRuleVersionsDetail -Id '1234567890' -WhatIf

        Shows the POST request to the /api/RuleVersions/{id}/detail endpoint without sending it

    .NOTES
        Endpoint : POST /api/RuleVersions/{id}/detail

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/RuleVersion/New-DattoEDRRuleVersionsDetail.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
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

        $ResourceUri = "/api/RuleVersions/$([System.Uri]::EscapeDataString($Id))/detail"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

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
