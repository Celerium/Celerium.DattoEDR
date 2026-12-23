---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: FileRep
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/FileRep/New-DattoEDRFileRepsCsv.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRFileRepsCsv
---

# New-DattoEDRFileRepsCsv

## SYNOPSIS

Downloads CSV data for the specified filter

## SYNTAX

### __AllParameterSets

```
New-DattoEDRFileRepsCsv [-Data] <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRFileRepsCsv cmdlet invokes the POST method of the /api/FileReps/csv endpoint (Downloads CSV data for the specified filter)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRFileRepsCsv -Data @{} -WhatIf
```

Shows the POST request to the /api/FileReps/csv endpoint without sending it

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
- avPositives (number)
- avResults (object)
- avThreatName (string)
- avTotal (number)
- created (string)
- dynamic (object)
- dynamicAnalysis (boolean)
- entropy (string)
- fileInfo (object)
- id (string)
- knownAs (string)
- lastProcessed (string)
- malicious (boolean)
- md5 (string)
- name (string)
- notAnalyzed (boolean)
- notMalicious (boolean)
- package (object)
- path (string)
- sha1 (string)
- sha256 (string)
- signature (object)
- size (number)
- source (string)
- ssdeep (string)
- static (object)
- staticAnalysis (boolean)
- suspicious (boolean)
- synapse (number)
- threatScore (number)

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

Endpoint : POST /api/FileReps/csv


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/FileRep/New-DattoEDRFileRepsCsv.html)
