---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: UserTask
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/UserTask/New-DattoEDRUserTasksReplaceOrCreate.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRUserTasksReplaceOrCreate
---

# New-DattoEDRUserTasksReplaceOrCreate

## SYNOPSIS

Replace an existing model instance or insert a new one into the data source

## SYNTAX

### __AllParameterSets

```
New-DattoEDRUserTasksReplaceOrCreate [-Data] <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRUserTasksReplaceOrCreate cmdlet invokes the POST method of the /api/UserTasks/replaceOrCreate endpoint (Replace an existing model instance or insert a new one into the data source)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRUserTasksReplaceOrCreate -Data @{} -WhatIf
```

Shows the POST request to the /api/UserTasks/replaceOrCreate endpoint without sending it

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
- agentId (string)
- archived (boolean)
- createdOn (string)
- data (object)
- endedOn (string)
- id (string)
- itemCount (number)
- jobId (string)
- message (string)
- name (string)
- progress (number)
- relatedId (string)
- startedOn (string)
- stats (object)
- status (string)
- type (string)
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : POST /api/UserTasks/replaceOrCreate


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/UserTask/New-DattoEDRUserTasksReplaceOrCreate.html)
