function New-DattoEDRSuppressionRuleVersionsDetail {
<#
    .SYNOPSIS
        gets the latest version for a suppression rule

    .DESCRIPTION
        The New-DattoEDRSuppressionRuleVersionsDetail cmdlet invokes the POST method of the /api/SuppressionRuleVersions/{id}/detail endpoint (gets the latest version for a suppression rule)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        SuppressionRuleVersion id

    .EXAMPLE
        New-DattoEDRSuppressionRuleVersionsDetail -Id '1234567890' -WhatIf

        Shows the POST request to the /api/SuppressionRuleVersions/{id}/detail endpoint without sending it

    .NOTES
        Endpoint : POST /api/SuppressionRuleVersions/{id}/detail

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRuleVersion/New-DattoEDRSuppressionRuleVersionsDetail.html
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

        $ResourceUri = "/api/SuppressionRuleVersions/$([System.Uri]::EscapeDataString($Id))/detail"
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
