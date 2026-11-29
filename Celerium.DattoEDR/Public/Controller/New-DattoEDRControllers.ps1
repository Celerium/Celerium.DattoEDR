function New-DattoEDRControllers {
<#
    .SYNOPSIS
        Create a new instance of the model and persist it into the data source

    .DESCRIPTION
        The New-DattoEDRControllers cmdlet invokes the POST method of the /api/Controllers endpoint (Create a new instance of the model and persist it into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

        Body properties:
        - active (boolean)
        - authorized (boolean)
        - createdOn (string)
        - heartbeat (string)
        - hostname (string)
        - id (string)
        - ip (string)
        - ipstring (string)
        - name (string)
        - os (string)

    .EXAMPLE
        New-DattoEDRControllers -Data @{} -WhatIf

        Shows the POST request to the /api/Controllers endpoint without sending it

    .NOTES
        Endpoint : POST /api/Controllers

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Controller/New-DattoEDRControllers.html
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

        $ResourceUri = "/api/Controllers"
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
