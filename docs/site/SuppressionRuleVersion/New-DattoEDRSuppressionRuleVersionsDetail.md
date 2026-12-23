---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: SuppressionRuleVersion
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRuleVersion/New-DattoEDRSuppressionRuleVersionsDetail.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: POST
PlatyPS schema version: 2024-05-01
title: New-DattoEDRSuppressionRuleVersionsDetail
---

# New-DattoEDRSuppressionRuleVersionsDetail

## SYNOPSIS

gets the latest version for a suppression rule

## SYNTAX

### __AllParameterSets

```
New-DattoEDRSuppressionRuleVersionsDetail [-Id] <string> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The New-DattoEDRSuppressionRuleVersionsDetail cmdlet invokes the POST method of the /api/SuppressionRuleVersions/{id}/detail endpoint (gets the latest version for a suppression rule)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
New-DattoEDRSuppressionRuleVersionsDetail -Id '1234567890' -WhatIf
```

Shows the POST request to the /api/SuppressionRuleVersions/{id}/detail endpoint without sending it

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

### -Id

SuppressionRuleVersion id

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

Endpoint : POST /api/SuppressionRuleVersions/{id}/detail


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/SuppressionRuleVersion/New-DattoEDRSuppressionRuleVersionsDetail.html)
