---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: BoxAutostart
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/BoxAutostart/New-DattoEDRBoxAutostartsCsv.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRBoxAutostartsCsv
---

# New-DattoEDRBoxAutostartsCsv

## SYNOPSIS

Downloads CSV data for the specified filter

## SYNTAX

### __AllParameterSets

```
New-DattoEDRBoxAutostartsCsv [-Data] <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRBoxAutostartsCsv cmdlet invokes the POST method of the /api/BoxAutostarts/csv endpoint (Downloads CSV data for the specified filter)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRBoxAutostartsCsv -Data @{} -WhatIf
```

Shows the POST request to the /api/BoxAutostarts/csv endpoint without sending it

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
- avTotal (number)
- boxId (string)
- commentCount (number)
- compromised (boolean)
- dynamicAnalysis (boolean)
- failed (boolean)
- fileRepId (string)
- flagColor (string)
- flagId (string)
- flagName (string)
- flagWeight (number)
- hasAvScan (boolean)
- hitCount (number)
- id (string)
- malicious (boolean)
- managed (boolean)
- md5 (string)
- name (string)
- notMalicious (boolean)
- path (string)
- sha1 (string)
- sha256 (string)
- signed (boolean)
- size (number)
- ssdeep (string)
- staticAnalysis (boolean)
- suspicious (boolean)
- synapse (number)
- threatName (string)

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

Endpoint : POST /api/BoxAutostarts/csv


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/BoxAutostart/New-DattoEDRBoxAutostartsCsv.html)
