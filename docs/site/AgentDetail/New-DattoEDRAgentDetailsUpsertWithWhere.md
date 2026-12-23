---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: AgentDetail
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/AgentDetail/New-DattoEDRAgentDetailsUpsertWithWhere.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRAgentDetailsUpsertWithWhere
---

# New-DattoEDRAgentDetailsUpsertWithWhere

## SYNOPSIS

Update an existing model instance or insert a new one into the data source based on the where criteria

## SYNTAX

### __AllParameterSets

```
New-DattoEDRAgentDetailsUpsertWithWhere [-Data] <Object> [[-Where] <Object>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRAgentDetailsUpsertWithWhere cmdlet invokes the POST method of the /api/AgentDetails/upsertWithWhere endpoint (Update an existing model instance or insert a new one into the data source based on the where criteria)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRAgentDetailsUpsertWithWhere -Data @{} -WhatIf
```

Shows the POST request to the /api/AgentDetails/upsertWithWhere endpoint without sending it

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

An object of model property name/value pairs

Body properties:
- active (boolean)
- activeSortKey (number)
- alertCount (number)
- authorized (boolean)
- authorizedSortKey (number)
- data (object)
- dattoAvEnabled (boolean)
- desktopUiEnabled (boolean)
- deviceGroupId (string)
- deviceGroupName (string)
- deviceId (string)
- dnsSecureEnabled (boolean)
- dnsSecureLastEnabled (string)
- eppData (object)
- hasAvLicense (boolean)
- hasEdrLicense (boolean)
- heartbeat (string)
- hostname (string)
- id (string)
- ip (string)
- ipPub (string)
- ipstring (string)
- ipstringPub (string)
- isolated (boolean)
- lastAvScanTime (string)
- lastAvScanType (string)
- locationId (string)
- locationName (string)
- markedForUninstall (boolean)
- markedForUpdate (boolean)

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

### -Where

Criteria to match model instances
Accepts a hashtable, an object, or a JSON string

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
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

Endpoint : POST /api/AgentDetails/upsertWithWhere


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/AgentDetail/New-DattoEDRAgentDetailsUpsertWithWhere.html)
