function New-DattoEDRJobsDelete {
<#
    .SYNOPSIS
        Deletes a job by name and id

    .DESCRIPTION
        The New-DattoEDRJobsDelete cmdlet invokes the POST method of the /api/Jobs/{id}/delete endpoint (Deletes a job by name and id)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Name
        Defines the name value

    .PARAMETER Id
        Defines the id value

    .EXAMPLE
        New-DattoEDRJobsDelete -Name 'Example' -Id '1234567890' -WhatIf

        Shows the POST request to the /api/Jobs/{id}/delete endpoint without sending it

    .NOTES
        Endpoint : POST /api/Jobs/{id}/delete

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/System/New-DattoEDRJobsDelete.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Jobs/$([System.Uri]::EscapeDataString($Id))/delete"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Name', 'Id'

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}
