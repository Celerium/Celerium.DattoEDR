---
document type: cmdlet
external help file: Celerium.DattoEDR-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.DattoEDR/site/Internal/Get-DattoEDRModuleSettings.html
Locale: en-US
Module Name: Celerium.DattoEDR
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-DattoEDRModuleSettings
---

# Get-DattoEDRModuleSettings

## SYNOPSIS

Gets the saved DattoEDR configuration settings

## SYNTAX

### Index (Default)

```
Get-DattoEDRModuleSettings [[-DattoEDRConfigPath] <string>] [[-DattoEDRConfigFile] <string>]
 [-OpenConfigFile] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - None

## DESCRIPTION

The Get-DattoEDRModuleSettings cmdlet gets the saved DattoEDR configuration settings
from the local system

By default the configuration file is stored in the following location:
    $env:USERPROFILE\Celerium.DattoEDR

## EXAMPLES

### EXAMPLE 1

```powershell
Get-DattoEDRModuleSettings
```

Gets the contents of the configuration file that was created with the
Export-DattoEDRModuleSettings

The default location of the DattoEDR configuration file is:
    $env:USERPROFILE\Celerium.DattoEDR\config.psd1

### EXAMPLE 2

```powershell
Get-DattoEDRModuleSettings -DattoEDRConfigPath C:\Celerium.DattoEDR -DattoEDRConfigFile MyConfig.psd1 -OpenConfFile
```

Opens the configuration file from the defined location in the default editor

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

### -OpenConfigFile

Opens the DattoEDR configuration file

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

- [](https://celerium.github.io/Celerium.DattoEDR/site/Internal/Get-DattoEDRModuleSettings.html)
