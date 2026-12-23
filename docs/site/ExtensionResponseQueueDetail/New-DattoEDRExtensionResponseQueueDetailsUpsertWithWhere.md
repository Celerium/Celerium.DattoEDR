---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: ExtensionResponseQueueDetail
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponseQueueDetail/New-DattoEDRExtensionResponseQueueDetailsUpsertWithWhere.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRExtensionResponseQueueDetailsUpsertWithWhere
---

# New-DattoEDRExtensionResponseQueueDetailsUpsertWithWhere

## SYNOPSIS

Update an existing model instance or insert a new one into the data source based on the where criteria

## SYNTAX

### __AllParameterSets

```
New-DattoEDRExtensionResponseQueueDetailsUpsertWithWhere [-Data] <Object> [[-Where] <Object>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRExtensionResponseQueueDetailsUpsertWithWhere cmdlet invokes the POST method of the /api/ExtensionResponseQueueDetails/upsertWithWhere endpoint (Update an existing model instance or insert a new one into the data source based on the where criteria)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRExtensionResponseQueueDetailsUpsertWithWhere -Data @{} -WhatIf
```

Shows the POST request to the /api/ExtensionResponseQueueDetails/upsertWithWhere endpoint without sending it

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
- createdOn (string)
- data (object)
- email (string)
- endedOn (string)
- extensionId (string)
- extensionName (string)
- filename (string)
- heartbeat (string)
- hostname (string)
- id (string)
- ip (string)
- startedOn (string)
- status (string)
- success (boolean)
- userId (string)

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

Endpoint : POST /api/ExtensionResponseQueueDetails/upsertWithWhere


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/ExtensionResponseQueueDetail/New-DattoEDRExtensionResponseQueueDetailsUpsertWithWhere.html)
