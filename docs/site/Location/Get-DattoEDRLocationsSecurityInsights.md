---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Location
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Location/Get-DattoEDRLocationsSecurityInsights.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRLocationsSecurityInsights
---

# Get-DattoEDRLocationsSecurityInsights

## SYNOPSIS

Get latest security insights for a location

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRLocationsSecurityInsights [-Id] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRLocationsSecurityInsights cmdlet invokes the GET method of the /api/Locations/{id}/security-insights endpoint (Get latest security insights for a location)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRLocationsSecurityInsights -Id '1234567890'
```

Returns the result of the /api/Locations/{id}/security-insights endpoint

## PARAMETERS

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

Endpoint : GET /api/Locations/{id}/security-insights


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Location/Get-DattoEDRLocationsSecurityInsights.html)
