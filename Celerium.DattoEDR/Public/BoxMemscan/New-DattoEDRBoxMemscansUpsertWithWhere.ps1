function New-DattoEDRBoxMemscansUpsertWithWhere {
<#
    .SYNOPSIS
        Update an existing model instance or insert a new one into the data source based on the where criteria

    .DESCRIPTION
        The New-DattoEDRBoxMemscansUpsertWithWhere cmdlet invokes the POST method of the /api/BoxMemscans/upsertWithWhere endpoint (Update an existing model instance or insert a new one into the data source based on the where criteria)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        An object of model property name/value pairs

        Body properties:
        - avPositives (number)
        - avTotal (number)
        - boxId (string)
        - commentCount (number)
        - compromised (boolean)
        - dynamicAnalysis (boolean)
        - failed (boolean)
        - fileRepId (string)
        - flagColor (string)
        - flagId (string)
        - flagName (string)
        - flagWeight (number)
        - id (string)
        - malicious (boolean)
        - md5 (string)
        - name (string)
        - notMalicious (boolean)
        - path (string)
        - protection (string)
        - sha1 (string)
        - sha256 (string)
        - size (number)
        - ssdeep (string)
        - staticAnalysis (boolean)
        - suspicious (boolean)
        - synapse (number)
        - threatName (string)
        - threatScore (number)
        - unknown (boolean)
        - whitelist (boolean)

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDRBoxMemscansUpsertWithWhere -Data @{} -WhatIf

        Shows the POST request to the /api/BoxMemscans/upsertWithWhere endpoint without sending it

    .NOTES
        Endpoint : POST /api/BoxMemscans/upsertWithWhere

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxMemscan/New-DattoEDRBoxMemscansUpsertWithWhere.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [object]$Where
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/api/BoxMemscans/upsertWithWhere"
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
