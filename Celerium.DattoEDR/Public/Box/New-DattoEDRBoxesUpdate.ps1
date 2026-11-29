function New-DattoEDRBoxesUpdate {
<#
    .SYNOPSIS
        Update instances of the model matched by {{where}} from the data source

    .DESCRIPTION
        The New-DattoEDRBoxesUpdate cmdlet invokes the POST method of the /api/Boxes/update endpoint (Update instances of the model matched by {{where}} from the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        An object of model property name/value pairs

        Body properties:
        - accountCount (number)
        - applicationCount (number)
        - artifactCount (number)
        - autostartCount (number)
        - connectionCount (number)
        - createdBy (string)
        - createdOn (string)
        - data (object)
        - driverCount (number)
        - filter (object)
        - filterOn (string)
        - hookCount (number)
        - hostCount (number)
        - id (string)
        - lastScannedOn (string)
        - memoryCount (number)
        - moduleCount (number)
        - name (string)
        - processCount (number)
        - refreshOn (string)
        - refreshedOn (string)
        - scriptCount (number)
        - targetId (string)
        - timeWindow (string)
        - totalHostCount (number)
        - updatedOn (string)

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDRBoxesUpdate -Data @{} -WhatIf

        Shows the POST request to the /api/Boxes/update endpoint without sending it

    .NOTES
        Endpoint : POST /api/Boxes/update

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Box/New-DattoEDRBoxesUpdate.html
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

        $ResourceUri = "/api/Boxes/update"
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
