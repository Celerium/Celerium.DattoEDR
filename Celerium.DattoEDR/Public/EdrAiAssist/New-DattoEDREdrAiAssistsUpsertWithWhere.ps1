function New-DattoEDREdrAiAssistsUpsertWithWhere {
<#
    .SYNOPSIS
        Update an existing model instance or insert a new one into the data source based on the where criteria

    .DESCRIPTION
        The New-DattoEDREdrAiAssistsUpsertWithWhere cmdlet invokes the POST method of the /api/EdrAiAssists/upsertWithWhere endpoint (Update an existing model instance or insert a new one into the data source based on the where criteria)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        An object of model property name/value pairs

        Body properties:
        - createdOn (string)
        - data (object)
        - description (string)
        - id (string)
        - name (string)
        - updatedOn (string)

    .PARAMETER Where
        Criteria to match model instances
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        New-DattoEDREdrAiAssistsUpsertWithWhere -Data @{} -WhatIf

        Shows the POST request to the /api/EdrAiAssists/upsertWithWhere endpoint without sending it

    .NOTES
        Endpoint : POST /api/EdrAiAssists/upsertWithWhere

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/EdrAiAssist/New-DattoEDREdrAiAssistsUpsertWithWhere.html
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

        $ResourceUri = "/api/EdrAiAssists/upsertWithWhere"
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
