---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: QuarantinedFile
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/QuarantinedFile/New-DattoEDRQuarantinedFilesUpsertWithWhere.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRQuarantinedFilesUpsertWithWhere
---

# New-DattoEDRQuarantinedFilesUpsertWithWhere

## SYNOPSIS

Update an existing model instance or insert a new one into the data source based on the where criteria

## SYNTAX

### __AllParameterSets

```
New-DattoEDRQuarantinedFilesUpsertWithWhere [-Data] <Object> [[-Where] <Object>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRQuarantinedFilesUpsertWithWhere cmdlet invokes the POST method of the /api/QuarantinedFiles/upsertWithWhere endpoint (Update an existing model instance or insert a new one into the data source based on the where criteria)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRQuarantinedFilesUpsertWithWhere -Data @{} -WhatIf
```

Shows the POST request to the /api/QuarantinedFiles/upsertWithWhere endpoint without sending it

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
- agentId (string)
- alertId (string)
- alertName (string)
- createdOn (string)
- data (object)
- detectionId (string)
- hostname (string)
- id (string)
- locationId (string)
- locationName (string)
- name (string)
- organizationId (string)
- organizationName (string)
- path (string)
- status (string)
- threat (string)
- updatedBy (string)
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

Endpoint : POST /api/QuarantinedFiles/upsertWithWhere


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/QuarantinedFile/New-DattoEDRQuarantinedFilesUpsertWithWhere.html)
