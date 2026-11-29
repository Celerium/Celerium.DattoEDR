function New-DattoEDRUserActivitiesReplaceOrCreate {
<#
    .SYNOPSIS
        Replace an existing model instance or insert a new one into the data source

    .DESCRIPTION
        The New-DattoEDRUserActivitiesReplaceOrCreate cmdlet invokes the POST method of the /api/UserActivities/replaceOrCreate endpoint (Replace an existing model instance or insert a new one into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

        Body properties:
        - action (string)
        - body (object)
        - createdOn (string)
        - id (string)
        - item (string)
        - params (object)
        - query (object)
        - relatedId (string)
        - relatedUrl (string)
        - remoteIp (string)
        - userId (string)

    .EXAMPLE
        New-DattoEDRUserActivitiesReplaceOrCreate -Data @{} -WhatIf

        Shows the POST request to the /api/UserActivities/replaceOrCreate endpoint without sending it

    .NOTES
        Endpoint : POST /api/UserActivities/replaceOrCreate

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/UserActivity/New-DattoEDRUserActivitiesReplaceOrCreate.html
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

        $ResourceUri = "/api/UserActivities/replaceOrCreate"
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
