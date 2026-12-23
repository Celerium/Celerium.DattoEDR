---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Box
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Box/New-DattoEDRBoxesReplace.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRBoxesReplace
---

# New-DattoEDRBoxesReplace

## SYNOPSIS

Replace attributes for a model instance and persist it into the data source

## SYNTAX

### __AllParameterSets

```
New-DattoEDRBoxesReplace [-Id] <string> -Data <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRBoxesReplace cmdlet invokes the POST method of the /api/Boxes/{id}/replace endpoint (Replace attributes for a model instance and persist it into the data source)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRBoxesReplace -Id '1234567890' -Data @{} -WhatIf
```

Shows the POST request to the /api/Boxes/{id}/replace endpoint without sending it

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

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Id

Model id

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

Endpoint : POST /api/Boxes/{id}/replace


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Box/New-DattoEDRBoxesReplace.html)
