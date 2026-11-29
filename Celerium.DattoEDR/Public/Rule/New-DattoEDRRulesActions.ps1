function New-DattoEDRRulesActions {
<#
    .SYNOPSIS
        Creates a new instance in actions of this model

    .DESCRIPTION
        The New-DattoEDRRulesActions cmdlet invokes the POST method of the /api/Rules/{id}/actions endpoint (Creates a new instance in actions of this model)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Rule id

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - action (string)
        - createdBy (string)
        - id (string)
        - ruleId (string)

    .EXAMPLE
        New-DattoEDRRulesActions -Id '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/Rules/{id}/actions endpoint without sending it

    .NOTES
        Endpoint : POST /api/Rules/{id}/actions

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Rule/New-DattoEDRRulesActions.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true)]
        [object]$Data
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/api/Rules/$([System.Uri]::EscapeDataString($Id))/actions"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
