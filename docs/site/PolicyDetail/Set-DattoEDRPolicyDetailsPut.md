---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: PolicyDetail
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/PolicyDetail/Set-DattoEDRPolicyDetailsPut.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-DattoEDRPolicyDetailsPut
---

# Set-DattoEDRPolicyDetailsPut

## SYNOPSIS

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

## SYNTAX

### List (Default)

```
Set-DattoEDRPolicyDetailsPut -Data <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ById

```
Set-DattoEDRPolicyDetailsPut [-Id] <string> -Data <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DattoEDRPolicyDetailsByIdPut

## DESCRIPTION

Parameter set [ List ] - The Set-DattoEDRPolicyDetailsPut cmdlet invokes the PUT method of the /api/PolicyDetails endpoint (Replace an existing model instance or insert a new one into the data source)

Parameter set [ ById ] - The Set-DattoEDRPolicyDetailsPut cmdlet invokes the PUT method of the /api/PolicyDetails/{id} endpoint (Replace attributes for a model instance and persist it into the data source)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DattoEDRPolicyDetailsPut -Data @{} -WhatIf
```

Shows the PUT request to the /api/PolicyDetails endpoint without sending it

### EXAMPLE 2

```powershell
Set-DattoEDRPolicyDetailsPut -Id '1234567890' -Data @{} -WhatIf
```

Shows the PUT request to the /api/PolicyDetails/{id} endpoint without sending it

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
- active (boolean)
- createdOn (string)
- data (object)
- description (string)
- disabled (boolean)
- hash (string)
- id (string)
- isDefault (boolean)
- name (string)
- type (string)
- typeName (string)
- updatedOn (string)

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

Model id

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

Endpoint : PUT /api/PolicyDetails
Endpoint : PUT /api/PolicyDetails/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/PolicyDetail/Set-DattoEDRPolicyDetailsPut.html)
