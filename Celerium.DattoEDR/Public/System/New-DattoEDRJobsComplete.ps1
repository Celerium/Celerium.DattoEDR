function New-DattoEDRJobsComplete {
<#
    .SYNOPSIS
        Marks a job as completed

    .DESCRIPTION
        The New-DattoEDRJobsComplete cmdlet invokes the POST method of the /api/Jobs/{id}/complete endpoint (Marks a job as completed)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Name
        Defines the name value

    .PARAMETER Id
        Defines the id value

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        optional response payload

    .EXAMPLE
        New-DattoEDRJobsComplete -Name 'Example' -Id '1234567890' -Data @{} -WhatIf

        Shows the POST request to the /api/Jobs/{id}/complete endpoint without sending it

    .NOTES
        Endpoint : POST /api/Jobs/{id}/complete

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/System/New-DattoEDRJobsComplete.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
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

        $ResourceUri = "/api/Jobs/$([System.Uri]::EscapeDataString($Id))/complete"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Name', 'Id', 'Data'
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
