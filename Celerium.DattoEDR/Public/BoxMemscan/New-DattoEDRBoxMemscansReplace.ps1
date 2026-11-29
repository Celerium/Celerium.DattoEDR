function New-DattoEDRBoxMemscansReplace {
<#
    .SYNOPSIS
        Replace attributes for a model instance and persist it into the data source

    .DESCRIPTION
        The New-DattoEDRBoxMemscansReplace cmdlet invokes the POST method of the /api/BoxMemscans/{id}/replace endpoint (Replace attributes for a model instance and persist it into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Model id

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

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

    .EXAMPLE
        New-DattoEDRBoxMemscansReplace -Id '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/BoxMemscans/{id}/replace endpoint without sending it

    .NOTES
        Endpoint : POST /api/BoxMemscans/{id}/replace

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/BoxMemscan/New-DattoEDRBoxMemscansReplace.html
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

        $ResourceUri = "/api/BoxMemscans/$([System.Uri]::EscapeDataString($Id))/replace"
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
