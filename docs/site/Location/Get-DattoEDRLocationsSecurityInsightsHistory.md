---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Location
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Location/Get-DattoEDRLocationsSecurityInsightsHistory.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRLocationsSecurityInsightsHistory
---

# Get-DattoEDRLocationsSecurityInsightsHistory

## SYNOPSIS

Get security insights history for a location

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRLocationsSecurityInsightsHistory [-Id] <string> [-Days <double>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRLocationsSecurityInsightsHistory cmdlet invokes the GET method of the /api/Locations/{id}/security-insights/history endpoint (Get security insights history for a location)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRLocationsSecurityInsightsHistory -Id '1234567890'
```

Returns the result of the /api/Locations/{id}/security-insights/history endpoint

## PARAMETERS

### -Days

Number of days of history to retrieve (default: 180)

```yaml
Type: System.Double
DefaultValue: 0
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

Location id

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

Endpoint : GET /api/Locations/{id}/security-insights/history


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Location/Get-DattoEDRLocationsSecurityInsightsHistory.html)
