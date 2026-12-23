---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: AgentDetail
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/AgentDetail/Set-DattoEDRAgentDetailsPut.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-DattoEDRAgentDetailsPut
---

# Set-DattoEDRAgentDetailsPut

## SYNOPSIS

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

## SYNTAX

### List (Default)

```
Set-DattoEDRAgentDetailsPut -Data <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ById

```
Set-DattoEDRAgentDetailsPut [-Id] <string> -Data <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-DattoEDRAgentDetailsByIdPut

## DESCRIPTION

Parameter set [ List ] - The Set-DattoEDRAgentDetailsPut cmdlet invokes the PUT method of the /api/AgentDetails endpoint (Replace an existing model instance or insert a new one into the data source)

Parameter set [ ById ] - The Set-DattoEDRAgentDetailsPut cmdlet invokes the PUT method of the /api/AgentDetails/{id} endpoint (Replace attributes for a model instance and persist it into the data source)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-DattoEDRAgentDetailsPut -Data @{} -WhatIf
```

Shows the PUT request to the /api/AgentDetails endpoint without sending it

### EXAMPLE 2

```powershell
Set-DattoEDRAgentDetailsPut -Id '1234567890' -Data @{} -WhatIf
```

Shows the PUT request to the /api/AgentDetails/{id} endpoint without sending it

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
- activeSortKey (number)
- alertCount (number)
- authorized (boolean)
- authorizedSortKey (number)
- data (object)
- dattoAvEnabled (boolean)
- desktopUiEnabled (boolean)
- deviceGroupId (string)
- deviceGroupName (string)
- deviceId (string)
- dnsSecureEnabled (boolean)
- dnsSecureLastEnabled (string)
- eppData (object)
- hasAvLicense (boolean)
- hasEdrLicense (boolean)
- heartbeat (string)
- hostname (string)
- id (string)
- ip (string)
- ipPub (string)
- ipstring (string)
- ipstringPub (string)
- isolated (boolean)
- lastAvScanTime (string)
- lastAvScanType (string)
- locationId (string)
- locationName (string)
- markedForUninstall (boolean)
- markedForUpdate (boolean)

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

Endpoint : PUT /api/AgentDetails
Endpoint : PUT /api/AgentDetails/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/AgentDetail/Set-DattoEDRAgentDetailsPut.html)
