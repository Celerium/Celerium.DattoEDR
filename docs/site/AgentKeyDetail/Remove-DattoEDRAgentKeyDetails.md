---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: AgentKeyDetail
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/AgentKeyDetail/Remove-DattoEDRAgentKeyDetails.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-DattoEDRAgentKeyDetails
---

# Remove-DattoEDRAgentKeyDetails

## SYNOPSIS

Delete all matching records / Delete a model instance by {{id}} from the data source

## SYNTAX

### List (Default)

```
Remove-DattoEDRAgentKeyDetails -Data <Object> [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ById

```
Remove-DattoEDRAgentKeyDetails [-Id] <string> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-DattoEDRAgentKeyDetailsById

## DESCRIPTION

Parameter set [ List ] - The Remove-DattoEDRAgentKeyDetails cmdlet invokes the DELETE method of the /api/AgentKeyDetails endpoint (Delete all matching records)

Parameter set [ ById ] - The Remove-DattoEDRAgentKeyDetails cmdlet invokes the DELETE method of the /api/AgentKeyDetails/{id} endpoint (Delete a model instance by {{id}} from the data source)

This is a write function.
It changes data in DattoEDR.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-DattoEDRAgentKeyDetails -Data @{} -WhatIf
```

Shows the DELETE request to the /api/AgentKeyDetails endpoint without sending it

### EXAMPLE 2

```powershell
Remove-DattoEDRAgentKeyDetails -Id '1234567890' -WhatIf
```

Shows the DELETE request to the /api/AgentKeyDetails/{id} endpoint without sending it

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
- where (string) - filter.where object

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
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

Endpoint : DELETE /api/AgentKeyDetails
Endpoint : DELETE /api/AgentKeyDetails/{id}


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/AgentKeyDetail/Remove-DattoEDRAgentKeyDetails.html)
