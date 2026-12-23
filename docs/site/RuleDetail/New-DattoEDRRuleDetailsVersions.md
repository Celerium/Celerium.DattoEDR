---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: RuleDetail
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/RuleDetail/New-DattoEDRRuleDetailsVersions.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRRuleDetailsVersions
---

# New-DattoEDRRuleDetailsVersions

## SYNOPSIS

Creates a new instance in versions of this model

## SYNTAX

### __AllParameterSets

```
New-DattoEDRRuleDetailsVersions [-Id] <string> -Data <Object> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRRuleDetailsVersions cmdlet invokes the POST method of the /api/RuleDetails/{id}/versions endpoint (Creates a new instance in versions of this model)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRRuleDetailsVersions -Id '1234567890' -Data @{} -WhatIf
```

Shows the POST request to the /api/RuleDetails/{id}/versions endpoint without sending it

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
- body (string)
- createdBy (string)
- createdOn (string)
- data (object)
- description (string)
- detectionEngine (string)
- id (string)
- mitreId (string)
- mitreTactic (string)
- name (string)
- recommendation (object)
- ruleId (string)
- severity (string)
- sha256 (string)
- short (string)

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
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

RuleDetail id

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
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

Endpoint : POST /api/RuleDetails/{id}/versions


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/RuleDetail/New-DattoEDRRuleDetailsVersions.html)
