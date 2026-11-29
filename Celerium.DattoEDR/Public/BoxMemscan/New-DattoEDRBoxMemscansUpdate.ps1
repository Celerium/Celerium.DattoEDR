function New-DattoEDRBoxMemscansUpdate {
<#
    .SYNOPSIS
        Update instances of the model matched by {{where}} from the data source

    .DESCRIPTION
        The New-DattoEDRBoxMemscansUpdate cmdlet invokes the POST method of the /api/BoxMemscans/update endpoint (Update instances of the model matched by {{where}} from the data source)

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
        New-DattoEDRBoxMemscansUpdate -Data @{} -WhatIf

        Shows the POST request to the /api/BoxMemscans/update endpoint without sending it

    .NOTES
        Endpoint : POST /api/BoxMemscans/update

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxMemscan/New-DattoEDRBoxMemscansUpdate.html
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

        $ResourceUri = "/api/BoxMemscans/update"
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
