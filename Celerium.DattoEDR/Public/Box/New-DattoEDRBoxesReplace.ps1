function New-DattoEDRBoxesReplace {
<#
    .SYNOPSIS
        Replace attributes for a model instance and persist it into the data source

    .DESCRIPTION
        The New-DattoEDRBoxesReplace cmdlet invokes the POST method of the /api/Boxes/{id}/replace endpoint (Replace attributes for a model instance and persist it into the data source)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Model id

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Model instance data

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

    .EXAMPLE
        New-DattoEDRBoxesReplace -Id '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/Boxes/{id}/replace endpoint without sending it

    .NOTES
        Endpoint : POST /api/Boxes/{id}/replace

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Box/New-DattoEDRBoxesReplace.html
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

        $ResourceUri = "/api/Boxes/$([System.Uri]::EscapeDataString($Id))/replace"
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
