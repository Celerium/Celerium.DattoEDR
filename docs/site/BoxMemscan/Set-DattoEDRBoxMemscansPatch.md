---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: BoxMemscan
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/BoxMemscan/Set-DattoEDRBoxMemscansPatch.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: PATCH
PlatyPS schema version: 2024-05-01
title: Set-DattoEDRBoxMemscansPatch
---

# Set-DattoEDRBoxMemscansPatch

## SYNOPSIS

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

## SYNTAX

### List (Default)

```
Set-DattoEDRBoxMemscansPatch -Data <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ById

```
Set-DattoEDRBoxMemscansPatch [-Id] <string> -Data <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DattoEDRBoxMemscansByIdPatch

## DESCRIPTION

Parameter set [ List ] - The Set-DattoEDRBoxMemscansPatch cmdlet invokes the PATCH method of the /api/BoxMemscans endpoint (Patch an existing model instance or insert a new one into the data source)

Parameter set [ ById ] - The Set-DattoEDRBoxMemscansPatch cmdlet invokes the PATCH method of the /api/BoxMemscans/{id} endpoint (Patch attributes for a model instance and persist it into the data source)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DattoEDRBoxMemscansPatch -Data @{} -WhatIf
```

Shows the PATCH request to the /api/BoxMemscans endpoint without sending it

### EXAMPLE 2

```powershell
Set-DattoEDRBoxMemscansPatch -Id '1234567890' -Data @{} -WhatIf
```

Shows the PATCH request to the /api/BoxMemscans/{id} endpoint without sending it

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
- id (string)
- malicious (boolean)
- md5 (string)
- name (string)
- notMalicious (boolean)
- path (string)
- protection (string)
- sha1 (string)
- sha256 (string)
- size (number)
- ssdeep (string)
- staticAnalysis (boolean)
- suspicious (boolean)
- synapse (number)
- threatName (string)
- threatScore (number)
- unknown (boolean)
- whitelist (boolean)

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: List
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

BoxMemscan id

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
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

Endpoint : PATCH /api/BoxMemscans
Endpoint : PATCH /api/BoxMemscans/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/BoxMemscan/Set-DattoEDRBoxMemscansPatch.html)
