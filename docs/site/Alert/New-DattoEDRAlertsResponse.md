---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Alert
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Alert/New-DattoEDRAlertsResponse.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRAlertsResponse
---

# New-DattoEDRAlertsResponse

## SYNOPSIS

Handles AV alerts agent response actions

## SYNTAX

### __AllParameterSets

```
New-DattoEDRAlertsResponse [-Data] <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRAlertsResponse cmdlet invokes the POST method of the /api/Alerts/response endpoint (Handles AV alerts agent response actions)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRAlertsResponse -Data @{} -WhatIf
```

Shows the POST request to the /api/Alerts/response endpoint without sending it

## PARAMETERS

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Data

Defines the request body.
Accepts a hashtable, an object, or a JSON string

Body properties:
- agentId (string)
- archived (boolean)
- avRatio (number)
- batchId (string)
- createdDate (string)
- createdOn (string)
- data (object)
- description (string)
- deviceId (string)
- eventTime (string)
- extensionSuccess (boolean)
- fileRepId (string)
- hostId (string)
- hostScanId (string)
- hostname (string)
- id (string)
- ip (string)
- itemId (string)
- managed (boolean)
- mitreId (string)
- mitreTactic (string)
- name (string)
- organizationId (string)
- organizationName (string)
- pulsewayId (string)
- responseData (string)
- rmmAccountId (string)
- rmmSiteId (string)
- scanId (string)
- search (string)

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : POST /api/Alerts/response


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Alert/New-DattoEDRAlertsResponse.html)
