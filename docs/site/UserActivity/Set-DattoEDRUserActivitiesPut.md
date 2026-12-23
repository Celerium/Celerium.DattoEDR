---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: UserActivity
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/UserActivity/Set-DattoEDRUserActivitiesPut.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-DattoEDRUserActivitiesPut
---

# Set-DattoEDRUserActivitiesPut

## SYNOPSIS

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

## SYNTAX

### List (Default)

```
Set-DattoEDRUserActivitiesPut -Data <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ById

```
Set-DattoEDRUserActivitiesPut [-Id] <string> -Data <Object> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DattoEDRUserActivitiesByIdPut

## DESCRIPTION

Parameter set [ List ] - The Set-DattoEDRUserActivitiesPut cmdlet invokes the PUT method of the /api/UserActivities endpoint (Replace an existing model instance or insert a new one into the data source)

Parameter set [ ById ] - The Set-DattoEDRUserActivitiesPut cmdlet invokes the PUT method of the /api/UserActivities/{id} endpoint (Replace attributes for a model instance and persist it into the data source)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DattoEDRUserActivitiesPut -Data @{} -WhatIf
```

Shows the PUT request to the /api/UserActivities endpoint without sending it

### EXAMPLE 2

```powershell
Set-DattoEDRUserActivitiesPut -Id '1234567890' -Data @{} -WhatIf
```

Shows the PUT request to the /api/UserActivities/{id} endpoint without sending it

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
- action (string)
- body (object)
- createdOn (string)
- id (string)
- item (string)
- params (object)
- query (object)
- relatedId (string)
- relatedUrl (string)
- remoteIp (string)
- userId (string)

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

Endpoint : PUT /api/UserActivities
Endpoint : PUT /api/UserActivities/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/UserActivity/Set-DattoEDRUserActivitiesPut.html)
