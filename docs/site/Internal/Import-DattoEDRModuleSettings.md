---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Internal/Import-DattoEDRModuleSettings.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Import-DattoEDRModuleSettings
---

# Import-DattoEDRModuleSettings

## SYNOPSIS

Imports the DattoEDR BaseURI, API, & JSON configuration information to the current session

## SYNTAX

### Set (Default)

```
Import-DattoEDRModuleSettings [[-DattoEDRConfigPath] <string>] [[-DattoEDRConfigFile] <string>]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Import-DattoEDRModuleSettings cmdlet imports the DattoEDR BaseURI, API, & JSON configuration
information stored in the DattoEDR configuration file to the users current session

By default the configuration file is stored in the following location:
    $env:USERPROFILE\Celerium.DattoEDR

The DATTOEDR_BASE_URI & DATTOEDR_API_KEY environment variables are also supported and
take precedence over the values stored in the configuration file

The older mixed case DattoEDR_BASE_URI & DattoEDR_API_KEY names still work, they are only
used when the uppercase variable is not set (the names are case sensitive on Linux & macOS)

## EXAMPLES

### EXAMPLE 1

```powershell
Import-DattoEDRModuleSettings
```

Validates that the configuration file created with the Export-DattoEDRModuleSettings cmdlet exists
then imports the stored data into the current users session

The default location of the DattoEDR configuration file is:
    $env:USERPROFILE\Celerium.DattoEDR\config.psd1

### EXAMPLE 2

```powershell
Import-DattoEDRModuleSettings -DattoEDRConfigPath C:\Celerium.DattoEDR -DattoEDRConfigFile MyConfig.psd1
```

Validates that the configuration file created with the Export-DattoEDRModuleSettings cmdlet exists
then imports the stored data into the current users session

The location of the DattoEDR configuration file in this example is:
    C:\Celerium.DattoEDR\MyConfig.psd1

## PARAMETERS

### -DattoEDRConfigFile

Define the name of the DattoEDR configuration file

By default the configuration file is named:
    config.psd1

```yaml
Type: System.String
DefaultValue: config.psd1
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

### -DattoEDRConfigPath

Define the location to store the DattoEDR configuration file

By default the configuration file is stored in the following location:
    $env:USERPROFILE\Celerium.DattoEDR

```yaml
Type: System.String
DefaultValue: $(Join-Path -Path $home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.DattoEDR"}else{".Celerium.DattoEDR"}) )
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.DattoEDR/site/Internal/Import-DattoEDRModuleSettings.html)
