function New-DattoEDRSuppressionRulePublishHistoryReplaceOrCreate {
<#
    .SYNOPSIS
        Replace an existing model instance or insert a new one into the data source

    .DESCRIPTION
        The New-DattoEDRSuppressionRulePublishHistoryReplaceOrCreate cmdlet invokes the POST method of the /api/SuppressionRulePublishHistory/replaceOrCreate endpoint (Replace an existing model instance or insert a new one into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

        Body properties:
        - createdOn (string)
        - id (string)
        - manifest (object)
        - publishedBy (string)

    .EXAMPLE
        New-DattoEDRSuppressionRulePublishHistoryReplaceOrCreate -Data @{} -WhatIf

        Shows the POST request to the /api/SuppressionRulePublishHistory/replaceOrCreate endpoint without sending it

    .NOTES
        Endpoint : POST /api/SuppressionRulePublishHistory/replaceOrCreate

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRulePublishHistory/New-DattoEDRSuppressionRulePublishHistoryReplaceOrCreate.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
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

        $ResourceUri = "/api/SuppressionRulePublishHistory/replaceOrCreate"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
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
