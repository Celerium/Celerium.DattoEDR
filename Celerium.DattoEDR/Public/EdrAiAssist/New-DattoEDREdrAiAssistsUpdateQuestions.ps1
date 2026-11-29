function New-DattoEDREdrAiAssistsUpdateQuestions {
<#
    .SYNOPSIS
        Update questions for EDR AI Assist

    .DESCRIPTION
        The New-DattoEDREdrAiAssistsUpdateQuestions cmdlet invokes the POST method of the /api/EdrAiAssists/update-questions endpoint (Update questions for EDR AI Assist)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        New-DattoEDREdrAiAssistsUpdateQuestions -WhatIf

        Shows the POST request to the /api/EdrAiAssists/update-questions endpoint without sending it

    .NOTES
        Endpoint : POST /api/EdrAiAssists/update-questions

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/EdrAiAssist/New-DattoEDREdrAiAssistsUpdateQuestions.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (

    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/EdrAiAssists/update-questions"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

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
