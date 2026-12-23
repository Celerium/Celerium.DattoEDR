---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Box
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Box/New-DattoEDRBoxesReplaceOrCreate.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRBoxesReplaceOrCreate
---

# New-DattoEDRBoxesReplaceOrCreate

## SYNOPSIS

Replace an existing model instance or insert a new one into the data source

## SYNTAX

### __AllParameterSets

```
New-DattoEDRBoxesReplaceOrCreate [-Data] <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRBoxesReplaceOrCreate cmdlet invokes the POST method of the /api/Boxes/replaceOrCreate endpoint (Replace an existing model instance or insert a new one into the data source)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRBoxesReplaceOrCreate -Data @{} -WhatIf
```

Shows the POST request to the /api/Boxes/replaceOrCreate endpoint without sending it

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

Endpoint : POST /api/Boxes/replaceOrCreate


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Box/New-DattoEDRBoxesReplaceOrCreate.html)
