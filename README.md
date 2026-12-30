# Import-ConfigData

A PowerShell module that loads configuration data from multiple file types.
The returned _Hashtable_ has the same structure regardless of the source format.

[![Build](https://github.com/cdhunt/Import-ConfigData/actions/workflows/powershell.yml/badge.svg?branch=main)](https://github.com/cdhunt/Import-ConfigData/actions/workflows/powershell.yml)
[![Tests](https://img.shields.io/testspace/pass-ratio/cdhunt/cdhunt%3AImport-ConfigData/main?label=tests)](https://cdhunt.testspace.com/projects/67974/spaces)
[![PowerShell Gallery](https://img.shields.io/powershellgallery/v/Import-ConfigData)](https://www.powershellgallery.com/packages/Import-ConfigData)
[![Downloads](https://img.shields.io/powershellgallery/dt/Import-ConfigData)](https://www.powershellgallery.com/packages/Import-ConfigData)

Supported types:

- [PSD1](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_data_files)
- [YAML](https://yaml.org/)
- [JSON](https://www.json.org/)
- [TOML](https://toml.io/)

## Install

```powershell
Install-PSResource Import-ConfigData
```

Works in Windows PowerShell 5.1 and in PowerShell 7. In Windows PowerShell, use `Install-Module Import-ConfigData` if `Install-PSResource` is not available.

## Documentation

The [documentation](docs/README.md) has a page for every command.

## Getting started

Return an object representing the contents of a PowerShell Data File.

```powershell
#config.psd1
@{
    DriveName = "data"
}
```

```powershell
$config = Import-ConfigData -Path config.psd1
$config.DriveName   # data
```

These config files all return the same PowerShell object.

```toml
#config.toml
DriveName = "data"
```

```yaml
#config.yml
DriveName: data
```

```json
{
    "DriveName": "data"
}
```

## Build

```powershell
./build.ps1 Build, Test
```

The module is in `publish/Import-ConfigData`. The build needs PowerShell 7.6 or later and the [.NET SDK](https://dotnet.microsoft.com/download) 8.0 or later. `./build.ps1 Test -TestShell powershell` runs the tests in Windows PowerShell 5.1. The build uses [bob.builder](https://github.com/cdhunt/bob/blob/main/builder/readme.md), and installs it if it is missing.

## Changelog and license

See the [changelog](Changelog.md) for the changes in each version. Licensed under the [Apache License 2.0](LICENSE).
