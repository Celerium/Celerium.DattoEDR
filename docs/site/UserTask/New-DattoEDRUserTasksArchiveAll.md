---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: UserTask
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/UserTask/New-DattoEDRUserTasksArchiveAll.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRUserTasksArchiveAll
---

# New-DattoEDRUserTasksArchiveAll

## SYNOPSIS

Archives all tasks

## SYNTAX

### __AllParameterSets

```
New-DattoEDRUserTasksArchiveAll [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRUserTasksArchiveAll cmdlet invokes the POST method of the /api/UserTasks/archiveAll endpoint (Archives all tasks)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRUserTasksArchiveAll -WhatIf
```

Shows the POST request to the /api/UserTasks/archiveAll endpoint without sending it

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

Endpoint : POST /api/UserTasks/archiveAll


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/UserTask/New-DattoEDRUserTasksArchiveAll.html)
