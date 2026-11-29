function New-DattoEDRTargetsArchiveUpdate {
<#
    .SYNOPSIS
        Update instances of the model matched by {{where}} from the data source

    .DESCRIPTION
        The New-DattoEDRTargetsArchiveUpdate cmdlet invokes the POST method of the /api/TargetsArchive/update endpoint (Update instances of the model matched by {{where}} from the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        An object of model property name/value pairs

        Body properties:
        - accessibleAddressCount (number)
        - activeAgentCount (number)
        - agentCount (number)
        - alertCount (number)
        - createdOn (string)
        - data (object)
        - deleted (boolean)
        - description (string)
        - id (string)
        - lastScannedOn (string)
        - name (string)
        - organizationId (string)
        - reachableAddressCount (number)
        - totalAddressCount (number)

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDRTargetsArchiveUpdate -Data @{} -WhatIf

        Shows the POST request to the /api/TargetsArchive/update endpoint without sending it

    .NOTES
        Endpoint : POST /api/TargetsArchive/update

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/TargetArchive/New-DattoEDRTargetsArchiveUpdate.html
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

        $ResourceUri = "/api/TargetsArchive/update"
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
