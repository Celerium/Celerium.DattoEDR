---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: RuleDetail
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/RuleDetail/Get-DattoEDRRuleDetailsVersions.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRRuleDetailsVersions
---

# Get-DattoEDRRuleDetailsVersions

## SYNOPSIS

Queries versions of RuleDetail / Find a related item by id for versions

## SYNTAX

### List (Default)

```
Get-DattoEDRRuleDetailsVersions [-Id] <string> [-Filter <Object>] [-AllResults] [<CommonParameters>]
```

### ById

```
Get-DattoEDRRuleDetailsVersions [-Id] <string> [-Fk] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-DattoEDRRuleDetailsVersionsById

## DESCRIPTION

Parameter set [ List ] - The Get-DattoEDRRuleDetailsVersions cmdlet invokes the GET method of the /api/RuleDetails/{id}/versions endpoint (Queries versions of RuleDetail)

Parameter set [ ById ] - The Get-DattoEDRRuleDetailsVersions cmdlet invokes the GET method of the /api/RuleDetails/{id}/versions/{fk} endpoint (Find a related item by id for versions)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRRuleDetailsVersions -Id '1234567890'
```

Returns the result of the /api/RuleDetails/{id}/versions endpoint

### EXAMPLE 2

```powershell
Get-DattoEDRRuleDetailsVersions -Id '1234567890' -Filter @{ limit = 10 }
```

Returns the first 10 items of the /api/RuleDetails/{id}/versions endpoint

### EXAMPLE 3

```powershell
Get-DattoEDRRuleDetailsVersions -Id '1234567890' -AllResults
```

Returns every item from the /api/RuleDetails/{id}/versions endpoint by paging through the results

### EXAMPLE 4

```powershell
Get-DattoEDRRuleDetailsVersions -Id '1234567890' -Fk '1234567890'
```

Returns the result of the /api/RuleDetails/{id}/versions/{fk} endpoint

## PARAMETERS

### -AllResults

Returns all items from the endpoint by paging through the results

The limit & skip properties of the filter parameter are used to page.
Any other filter property is kept

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: List
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Filter

Defines the filter value

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: List
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Fk

Foreign key for versions

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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
- Name: ById
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
- Name: List
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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

Endpoint : GET /api/RuleDetails/{id}/versions
Endpoint : GET /api/RuleDetails/{id}/versions/{fk}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/RuleDetail/Get-DattoEDRRuleDetailsVersions.html)
