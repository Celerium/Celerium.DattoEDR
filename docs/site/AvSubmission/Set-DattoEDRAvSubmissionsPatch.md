---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: AvSubmission
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/AvSubmission/Set-DattoEDRAvSubmissionsPatch.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: PATCH
PlatyPS schema version: 2024-05-01
title: Set-DattoEDRAvSubmissionsPatch
---

# Set-DattoEDRAvSubmissionsPatch

## SYNOPSIS

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

## SYNTAX

### List (Default)

```
Set-DattoEDRAvSubmissionsPatch -Data <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ById

```
Set-DattoEDRAvSubmissionsPatch [-Id] <string> -Data <Object> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DattoEDRAvSubmissionsByIdPatch

## DESCRIPTION

Parameter set [ List ] - The Set-DattoEDRAvSubmissionsPatch cmdlet invokes the PATCH method of the /api/AvSubmissions endpoint (Patch an existing model instance or insert a new one into the data source)

Parameter set [ ById ] - The Set-DattoEDRAvSubmissionsPatch cmdlet invokes the PATCH method of the /api/AvSubmissions/{id} endpoint (Patch attributes for a model instance and persist it into the data source)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DattoEDRAvSubmissionsPatch -Data @{} -WhatIf
```

Shows the PATCH request to the /api/AvSubmissions endpoint without sending it

### EXAMPLE 2

```powershell
Set-DattoEDRAvSubmissionsPatch -Id '1234567890' -Data @{} -WhatIf
```

Shows the PATCH request to the /api/AvSubmissions/{id} endpoint without sending it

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
- completedOn (string)
- createdOn (string)
- data (object)
- id (string)
- result (object)
- status (string)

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

AvSubmission id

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

Endpoint : PATCH /api/AvSubmissions
Endpoint : PATCH /api/AvSubmissions/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/AvSubmission/Set-DattoEDRAvSubmissionsPatch.html)
