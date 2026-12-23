---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: SuppressionRulePublishHistory
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRulePublishHistory/Set-DattoEDRSuppressionRulePublishHistoryPatch.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: PATCH
PlatyPS schema version: 2024-05-01
title: Set-DattoEDRSuppressionRulePublishHistoryPatch
---

# Set-DattoEDRSuppressionRulePublishHistoryPatch

## SYNOPSIS

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

## SYNTAX

### List (Default)

```
Set-DattoEDRSuppressionRulePublishHistoryPatch -Data <Object> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### ById

```
Set-DattoEDRSuppressionRulePublishHistoryPatch [-Id] <string> -Data <Object> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DattoEDRSuppressionRulePublishHistoryByIdPatch

## DESCRIPTION

Parameter set [ List ] - The Set-DattoEDRSuppressionRulePublishHistoryPatch cmdlet invokes the PATCH method of the /api/SuppressionRulePublishHistory endpoint (Patch an existing model instance or insert a new one into the data source)

Parameter set [ ById ] - The Set-DattoEDRSuppressionRulePublishHistoryPatch cmdlet invokes the PATCH method of the /api/SuppressionRulePublishHistory/{id} endpoint (Patch attributes for a model instance and persist it into the data source)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DattoEDRSuppressionRulePublishHistoryPatch -Data @{} -WhatIf
```

Shows the PATCH request to the /api/SuppressionRulePublishHistory endpoint without sending it

### EXAMPLE 2

```powershell
Set-DattoEDRSuppressionRulePublishHistoryPatch -Id '1234567890' -Data @{} -WhatIf
```

Shows the PATCH request to the /api/SuppressionRulePublishHistory/{id} endpoint without sending it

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
- manifest (object)
- publishedBy (string)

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

SuppressionRulePublishHistory id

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

Endpoint : PATCH /api/SuppressionRulePublishHistory
Endpoint : PATCH /api/SuppressionRulePublishHistory/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRulePublishHistory/Set-DattoEDRSuppressionRulePublishHistoryPatch.html)
