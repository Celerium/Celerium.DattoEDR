---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Policy
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Policy/Get-DattoEDRPoliciesAssignmentCount.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRPoliciesAssignmentCount
---

# Get-DattoEDRPoliciesAssignmentCount

## SYNOPSIS

Calls the GET method of the /api/Policies/{id}/assignmentCount endpoint

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRPoliciesAssignmentCount [-Id] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRPoliciesAssignmentCount cmdlet invokes the GET method of the /api/Policies/{id}/assignmentCount endpoint (Calls the /api/Policies/{id}/assignmentCount endpoint)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRPoliciesAssignmentCount -Id '1234567890'
```

Returns the result of the /api/Policies/{id}/assignmentCount endpoint

## PARAMETERS

### -Id

Defines the id value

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

Endpoint : GET /api/Policies/{id}/assignmentCount


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Policy/Get-DattoEDRPoliciesAssignmentCount.html)
