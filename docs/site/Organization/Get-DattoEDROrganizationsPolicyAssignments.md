---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Organization
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Organization/Get-DattoEDROrganizationsPolicyAssignments.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDROrganizationsPolicyAssignments
---

# Get-DattoEDROrganizationsPolicyAssignments

## SYNOPSIS

Calls the GET method of the /api/Organizations/{id}/policyAssignments endpoint

## SYNTAX

### __AllParameterSets

```
Get-DattoEDROrganizationsPolicyAssignments [-Id] <string> [-Filter <Object>] [-AllResults]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDROrganizationsPolicyAssignments cmdlet invokes the GET method of the /api/Organizations/{id}/policyAssignments endpoint (Calls the /api/Organizations/{id}/policyAssignments endpoint)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDROrganizationsPolicyAssignments -Id '1234567890'
```

Returns the result of the /api/Organizations/{id}/policyAssignments endpoint

### EXAMPLE 2

```powershell
Get-DattoEDROrganizationsPolicyAssignments -Id '1234567890' -Filter @{ limit = 10 }
```

Returns the first 10 items of the /api/Organizations/{id}/policyAssignments endpoint

### EXAMPLE 3

```powershell
Get-DattoEDROrganizationsPolicyAssignments -Id '1234567890' -AllResults
```

Returns every item from the /api/Organizations/{id}/policyAssignments endpoint by paging through the results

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

### -Filter

Defines the filter value

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

Organization ID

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

Endpoint : GET /api/Organizations/{id}/policyAssignments


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Organization/Get-DattoEDROrganizationsPolicyAssignments.html)
