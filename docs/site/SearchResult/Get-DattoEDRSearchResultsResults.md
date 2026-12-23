---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: SearchResult
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/SearchResult/Get-DattoEDRSearchResultsResults.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRSearchResultsResults
---

# Get-DattoEDRSearchResultsResults

## SYNOPSIS

Returns search results

## SYNTAX

### __AllParameterSets

```
Get-DattoEDRSearchResultsResults [[-Page] <long>] [[-PageSize] <long>] [[-SearchRequestId] <string>]
 [[-SortField] <string>] [[-SortOrder] <string>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRSearchResultsResults cmdlet invokes the GET method of the /api/SearchResults/results endpoint (Returns search results)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRSearchResultsResults
```

Returns the result of the /api/SearchResults/results endpoint

## PARAMETERS

### -Page

Defines the page value

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PageSize

Defines the pageSize value

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SearchRequestId

Defines the searchRequestId value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SortField

Defines the sortField value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SortOrder

Defines the sortOrder value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 4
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

## OUTPUTS

## NOTES

Endpoint : GET /api/SearchResults/results


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/SearchResult/Get-DattoEDRSearchResultsResults.html)
