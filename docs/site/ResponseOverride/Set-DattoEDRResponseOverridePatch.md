---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: ResponseOverride
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/ResponseOverride/Set-DattoEDRResponseOverridePatch.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: PATCH
PlatyPS schema version: 2024-05-01
title: Set-DattoEDRResponseOverridePatch
---

# Set-DattoEDRResponseOverridePatch

## SYNOPSIS

Patch an existing model instance or insert a new one into the data source

## SYNTAX

### __AllParameterSets

```
Set-DattoEDRResponseOverridePatch [-Data] <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Set-DattoEDRResponseOverridePatch cmdlet invokes the PATCH method of the /api/ResponseOverride endpoint (Patch an existing model instance or insert a new one into the data source)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DattoEDRResponseOverridePatch -Data @{} -WhatIf
```

Shows the PATCH request to the /api/ResponseOverride endpoint without sending it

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
- createdOn (string)
- id (string)
- isolateHost (boolean)
- killProcess (boolean)
- policyId (string)
- quarantineFile (boolean)
- ruleId (string)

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

Endpoint : PATCH /api/ResponseOverride


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/ResponseOverride/Set-DattoEDRResponseOverridePatch.html)
