---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: BoxAutostart
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/BoxAutostart/New-DattoEDRBoxAutostartsAnalyze.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRBoxAutostartsAnalyze
---

# New-DattoEDRBoxAutostartsAnalyze

## SYNOPSIS

Submits all files for advanced analysis that match the where condition up to a maximum of 100 files. Previously analyzed files will be excluded

## SYNTAX

### __AllParameterSets

```
New-DattoEDRBoxAutostartsAnalyze [[-Where] <Object>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRBoxAutostartsAnalyze cmdlet invokes the POST method of the /api/BoxAutostarts/analyze endpoint (Submits all files for advanced analysis that match the where condition up to a maximum of 100 files.
Previously analyzed files will be excluded)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRBoxAutostartsAnalyze -WhatIf
```

Shows the POST request to the /api/BoxAutostarts/analyze endpoint without sending it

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

### -Where

Criteria to select files
Accepts a hashtable, an object, or a JSON string

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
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

Endpoint : POST /api/BoxAutostarts/analyze


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/BoxAutostart/New-DattoEDRBoxAutostartsAnalyze.html)
