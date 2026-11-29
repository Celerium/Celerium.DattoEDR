function Set-DattoEDRUsersUserActivityById {
<#
    .SYNOPSIS
        Update a related item by id for userActivity

    .DESCRIPTION
        The Set-DattoEDRUsersUserActivityById cmdlet invokes the PUT method of the /api/users/{id}/userActivity/{fk} endpoint (Update a related item by id for userActivity)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        UserIdentity id

    .PARAMETER Fk
        Foreign key for userActivity

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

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
        Set-DattoEDRUsersUserActivityById -Id '1234567890' -Fk '1234567890' -Data @{} -WhatIf

        Shows the PUT request to the /api/users/{id}/userActivity/{fk} endpoint without sending it

    .NOTES
        Endpoint : PUT /api/users/{id}/userActivity/{fk}

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/User/Set-DattoEDRUsersUserActivityById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Fk,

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

        $ResourceUri = "/api/users/$([System.Uri]::EscapeDataString($Id))/userActivity/$([System.Uri]::EscapeDataString($Fk))"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Fk', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
