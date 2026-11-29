function New-DattoEDROrganizationsUpdateDesktopUi {
<#
    .SYNOPSIS
        enables or disables and sets desktop ui settings to organization

    .DESCRIPTION
        The New-DattoEDROrganizationsUpdateDesktopUi cmdlet invokes the POST method of the /api/Organizations/updateDesktopUi endpoint (enables or disables and sets desktop ui settings to organization)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - agentCount (number)
        - alertCount (number)
        - createdOn (string)
        - data (object)
        - description (string)
        - desktopUiEnabled (boolean)
        - id (string)
        - locationCount (number)
        - name (string)
        - tenantId (string)

    .EXAMPLE
        New-DattoEDROrganizationsUpdateDesktopUi -Data @{} -WhatIf

        Shows the POST request to the /api/Organizations/updateDesktopUi endpoint without sending it

    .NOTES
        Endpoint : POST /api/Organizations/updateDesktopUi

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Organization/New-DattoEDROrganizationsUpdateDesktopUi.html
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

        $ResourceUri = "/api/Organizations/updateDesktopUi"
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
