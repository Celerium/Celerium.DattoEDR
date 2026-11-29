---
Module Name: Celerium.DattoEDR
online version: https://github.com/Celerium/Celerium.DattoEDR
title: Home
has_children: true
layout: default
nav_order: 1
---

<h1 align="center">
  <br>
  <a href="https://DattoEDR.com"><img src="https://raw.githubusercontent.com/Celerium/Celerium.DattoEDR/refs/heads/main/.github/images/PoSHGallery_Celerium.DattoEDR.png" alt="Celerium.DattoEDR" width="200"></a>
  <br>
  Celerium.DattoEDR
  <br>
</h1>

[![CI][CI-shield]][CI-url]
[![GitHub_Pages][GitHub_Pages-shield]][GitHub_Pages-url]

[![PoshGallery_Version][PoshGallery_Version-shield]][PoshGallery_Version-url]
[![PoshGallery_Platforms][PoshGallery_Platforms-shield]][PoshGallery_Platforms-url]
[![PoshGallery_Downloads][PoshGallery_Downloads-shield]][PoshGallery_Downloads-url]
[![codeSize][codeSize-shield]][codeSize-url]

[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]

[![GitHub_License][GitHub_License-shield]][GitHub_License-url]

<a name="readme-top"></a>

<!-- PROJECT LOGO -->
<br />
<div align="center">
  <a href="https://DattoEDR.com">
    <img src="https://raw.githubusercontent.com/Celerium/Celerium.DattoEDR/refs/heads/main/.github/images/PoSHGitHub_Celerium.DattoEDR.png" alt="Logo">
  </a>

  <p align="center">
    <a href="https://www.powershellgallery.com/packages/Celerium.DattoEDR" target="_blank">PowerShell Gallery</a>
    ·
    <a href="https://github.com/Celerium/Celerium.DattoEDR/issues/new/choose" target="_blank">Report Bug</a>
    ·
    <a href="https://github.com/Celerium/Celerium.DattoEDR/issues/new/choose" target="_blank">Request Feature</a>
  </p>
</div>

---

## Thanks

Big thanks to Kevin Tegelaar [DattoEDRAPI](https://github.com/KelvinTegelaar/DattoEDRAPI) for being the basis of what I used to create this module. I have learned a lot from his work and it has been a great help in understanding how to interact with APIs overall.

## About The Project

The [Celerium.DattoEDR](https://www.powershellgallery.com/packages/Celerium.DattoEDR) PowerShell wrapper offers a way to read & (with strict safeguards) change data in the DattoEDR (Infocyte Pulse) REST API (v1). This module serves to abstract away the details of interacting with DattoEDR's API endpoints in such a way that is consistent with PowerShell nomenclature. This gives system administrators and PowerShell developers a convenient and familiar way of using DattoEDR's API to create documentation scripts, automation, and integrations.

- :book: **Celerium.DattoEDR** project documentation can be found on [Github Pages](https://celerium.github.io/Celerium.DattoEDR/)
- :book: DattoEDR's REST API is documented by the LoopBack API Explorer that is hosted on your own console at `https://<your-console>/explorer/`. See [Using LoopBack API Explorer](https://edr.datto.com/help/Content/09-navigating-admin-options/api-loopback-explorer.html)

A function is generated for every endpoint in the DattoEDR OpenAPI spec ([DattoEDR-1.0.0.json](https://github.com/Celerium/Celerium.DattoEDR/blob/main/docs/DattoEDR-1.0.0.json)) and every endpoint is tracked in the [endpoints.csv](https://github.com/Celerium/Celerium.DattoEDR/blob/main/docs/endpoints.csv) file.

:warning: **Any function that is not a read-only `Get-` function can change data.** See [Write functions](#write-functions).

In order to maintain PowerShell best practices, only approved verbs are used and PowerShell's `verb-noun` nomenclature is respected. Each noun is prefixed with `DattoEDR` in an attempt to prevent naming problems.

- GET -> `Get-DattoEDR*`
- POST -> `New-DattoEDR*`
- PATCH -> `Set-DattoEDR*`
- PUT -> `Set-DattoEDR*`
- DELETE -> `Remove-DattoEDR*`

When a PUT and a PATCH of the same path would get the same name, the method is added to the end of the name, such as `Set-DattoEDRFlagsPatch` & `Set-DattoEDRFlagsPut`.

For example, one might access the `/api/Agents/count` endpoint by running the following PowerShell command:

```posh
Get-DattoEDRAgentsCount
```

- Function names are built from the endpoint path, such as `/api/Agents` is `Get-DattoEDRAgents`
- An endpoint & its single item endpoint (`/api/Agents` & `/api/Agents/{id}`) with the same method are **one function** that uses the parameter sets `List` & `ById`. `Get-DattoEDRAgents` lists agents & `Get-DattoEDRAgents -Id 123` gets one agent. The old names such as `Get-DattoEDRAgentsById` still work as aliases
- DattoEDR uses [LoopBack](https://loopback.io/doc/en/lb3/Querying-data.html) queries. The `-filter` parameter (fields, where, include, order, limit, skip) & the `-where` parameter (count endpoints) accept a hashtable or a JSON string
- List endpoints also have an `-AllResults` switch that pages through the results for you with the `limit` & `skip` properties of the filter
- The HEAD endpoints do not have a function, use the matching `Get-DattoEDR*Exists` function instead

### Write functions

The `New-`, `Set-`, & `Remove-` functions change data in DattoEDR. They do not have any extra protection built into the module, so use them with care on a production console:

- Every write function supports `-WhatIf`, which shows what would be sent without sending anything
- Every write function has a `ConfirmImpact` of `High`, so PowerShell asks for confirmation before the request is sent unless `-Confirm:$false` is used
- The few `GET` endpoints that change data (such as `refreshAccessToken`) are also treated as write functions
- A write request is never retried automatically
- The unit tests, the live tests, & the examples never send a write request

```posh
# Shows the request that would be sent, nothing is sent
New-DattoEDRFlags -Data @{ name = 'Example' } -WhatIf
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Install

This module can be installed directly from the [PowerShell Gallery](https://www.powershellgallery.com/packages/Celerium.DattoEDR) with the following command:

```posh
Install-Module -Name Celerium.DattoEDR
```

- :information_source: This module supports Windows PowerShell 5.1 and PowerShell 7+ on Windows, Linux, & macOS. Every change is tested on all of them by the [CI workflow](https://github.com/Celerium/Celerium.DattoEDR/blob/main/.github/workflows/ci.yml).
- :information_source: If you are running an older version of PowerShell, or if PowerShellGet is unavailable, you can manually download the *main* branch and place the latest version of *Celerium.DattoEDR* from the build folder into the *(default)* `C:\Program Files\WindowsPowerShell\Modules` folder.

**Celerium.DattoEDR** project documentation can be found on [Github Pages](https://celerium.github.io/Celerium.DattoEDR/)

- A full list of functions can be retrieved by running `Get-Command -Module Celerium.DattoEDR`.
- Help info and a list of parameters can be found by running `Get-Help <command name>`, such as:

```posh
Get-Help Get-DattoEDRAgents
Get-Help Get-DattoEDRAgents -Full
```

- Use wildcards to find the function for an endpoint:

```posh
Get-Command -Module Celerium.DattoEDR -Name Get-DattoEDR*Threat*
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Initial Setup

After installing this module, you will need to configure your *API data* that is used to talk with the DattoEDR API.

1. Run `Add-DattoEDRBaseURI -BaseUri https://your-console.infocyte.com`
   - Use the url of your DattoEDR console, only `https` is supported
   <br>

2. Run `Add-DattoEDRAPIKey`
   - It will prompt you to enter your API token as a secure string, or use `Add-DattoEDRAPIKey -ApiKey 'token'`
   - Create an API token via *Admin > Users & Tokens > API Tokens* (or *My Settings > API Tokens*). Use a user that only has the **read-only** permissions that you need. The token is shown once & expires after one year. See [Generating Datto EDR API tokens](https://edr.datto.com/help/Content/09-navigating-admin-options/api-generate-token.htm)
   - The token is sent as the raw value of the `Authorization` header (a `Bearer ` prefix is rejected by the API)
   <br>

3. [**optional**] Run `Test-DattoEDRAPIKey`
   - Makes a single GET request to the `/api/Agents/count` endpoint to validate the base uri & API token
   <br>

4. [**optional**] Run `Export-DattoEDRModuleSettings`
   - This will create a config file at `%UserProfile%\Celerium.DattoEDR` that holds the *base uri* & *API token* information.
   - Next time you run `Import-Module -Name Celerium.DattoEDR`, this configuration file will automatically be loaded.
   - :warning: Exporting module settings encrypts your API access token in a format that can **only be unencrypted by the user principal** that encrypted the secret. It makes use of .NET DPAPI, which for Windows uses reversible encrypted tied to your user principal. This means that you **cannot copy** your configuration file to another computer or user account and expect it to work.
   - :warning: However in Linux\Unix operating systems the secret keys are more obfuscated than encrypted so it is recommend to use environment variables or a more secure & cross-platform storage method.

**Environment variables** (recommended for CI\CD, Linux, & macOS) are loaded when the module is imported and take precedence over the configuration file:

```posh
$env:DATTOEDR_BASE_URI = 'https://your-console.infocyte.com'
$env:DATTOEDR_API_KEY  = 'your-api-token'
Import-Module -Name Celerium.DattoEDR
```

- :information_source: The older mixed case `DattoEDR_BASE_URI` & `DattoEDR_API_KEY` names (used by version 1.0.0) still work. They are only used when the uppercase variable is not set, which matters on Linux & macOS where environment variable names are case sensitive.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Usage

Calling an API endpoint is as simple as running its `Get-DattoEDR*` function. Limit what you retrieve with the `-filter` (list endpoints) & `-where` (count endpoints) parameters.

```posh
# Count the agents
(Get-DattoEDRAgentsCount).count

# Count the agents that match a condition
(Get-DattoEDRAgentsCount -Where @{ isolated = $false }).count

# Get the first 10 agents
Get-DattoEDRAgents -Filter @{ limit = 10 }

# Find an agent by its hostname
Get-DattoEDRAgents -Filter @{ where = @{ hostname = 'SERVER01' } }

# Get every agent, 1000 at a time
Get-DattoEDRAgents -Filter @{ limit = 1000 } -AllResults

# Get the latest alerts
Get-DattoEDRAlerts -Filter @{ limit = 10; order = 'createdOn DESC' }

# Get a single item by id
Get-DattoEDRAgents -Id '04e9e110-d0f3-4922-9fa6-9640e4d59c86'
```

- The full list of endpoints & their functions is tracked in the [endpoints.csv](https://github.com/Celerium/Celerium.DattoEDR/blob/main/docs/endpoints.csv) file and on [Github Pages](https://celerium.github.io/Celerium.DattoEDR/).
- Example scripts can be found in the [examples](https://github.com/Celerium/Celerium.DattoEDR/tree/main/examples) folder of this repository. They only use read-only requests.

### Supported functions

The module has **1617** public functions in **102** categories that cover all **1869** GET, POST, PUT, PATCH, & DELETE endpoints in the spec (the 93 HEAD endpoints are tracked but use the `Get-DattoEDR*Exists` functions). **665** are read-only `Get-` functions & **952** are write functions (including 6 `Get-` functions for `GET` endpoints that change data). The following table shows a few of them:

|Category    |EndpointUri           |Method|Function                          |Example                       |
|------------|----------------------|------|----------------------------------|------------------------------|
|Agent       |/api/Agents           |GET   |Get-DattoEDRAgents                |Invoke-AgentInventoryExample  |
|Agent       |/api/Agents/{id}      |GET   |Get-DattoEDRAgents (ById)         |                              |
|Agent       |/api/Agents/count     |GET   |Get-DattoEDRAgentsCount           |Invoke-AgentInventoryExample  |
|Alert       |/api/Alerts           |GET   |Get-DattoEDRAlerts                |Invoke-AlertOverviewExample   |
|Flag        |/api/Flags            |POST  |New-DattoEDRFlags                 |                              |
|Flag        |/api/Flags/{id}       |PATCH |Set-DattoEDRFlagsPatch (ById)     |                              |
|Flag        |/api/Flags/{id}       |DELETE|Remove-DattoEDRFlagsById          |                              |
|...         |...                   |...   |...                               |                              |

### Development

The module is built from the files in this repository with the scripts in the [build](https://github.com/Celerium/Celerium.DattoEDR/tree/main/build) folder. The same steps are run by the GitHub Actions workflows in [.github/workflows](https://github.com/Celerium/Celerium.DattoEDR/tree/main/.github/workflows).

|Script                      |Description                                                                                                  |
|----------------------------|-------------------------------------------------------------------------------------------------------------|
|Install-Prerequisites.ps1   |Installs the latest ModuleBuilder, Pester, Microsoft.PowerShell.PlatyPS, & PSScriptAnalyzer                  |
|New-PublicFunctions.ps1     |(PowerShell 7+) Regenerates every public function, the manifest entries, & `docs/endpoints.csv` from the spec|
|Get-DattoEDRSpec.ps1        |Downloads the online spec to `docs/DattoEDR-<version>.json`                                                  |
|Compare-DattoEDRSpec.ps1    |Compares the newest local spec in `docs` with the online spec & optionally updates it                         |
|Invoke-ModuleBuild.ps1      |Builds the module into `build/Celerium.DattoEDR/<version>`                                                   |
|Invoke-PesterTests.ps1      |Runs the Pester tests against the source or built module                                                     |
|Invoke-HelpContent.ps1      |Regenerates the GitHub pages documentation in `docs`                                                         |
|Publish-CeleriumModule.ps1  |Publishes the built module to the PowerShell Gallery                                                         |

The scripts never delete files. Public functions that are no longer generated are moved to `build/Archive/<date>` (ignored by git).

The built module (`build/Celerium.DattoEDR/<version>`) is self-contained: one `.psd1`, one `.psm1` with every function, & the newest OpenAPI spec (`DattoEDR-<version>.json`). The documentation is generated with [Microsoft.PowerShell.PlatyPS](https://www.powershellgallery.com/packages/Microsoft.PowerShell.PlatyPS) (the successor of the legacy platyPS module), so it can be built on Windows, Linux, & macOS.

```posh
./build/Install-Prerequisites.ps1
./build/Invoke-PesterTests.ps1 -Version 1.1.0 -BuildTarget notBuilt
./build/Invoke-ModuleBuild.ps1 -Version 1.1.0
./build/Invoke-PesterTests.ps1 -Version 1.1.0 -BuildTarget built
./build/Invoke-HelpContent.ps1
```

To support a newer version of the API, run `./build/Compare-DattoEDRSpec.ps1` to see what changed in the online spec (`https://<your-console>/explorer/openapi.json`) compared with the newest spec in `docs`. Every DattoEDR tenant has its own console, so the spec scripts use the console of the `DATTOEDR_BASE_URI` environment variable (or the base uri of the current session, or `-Uri`); there is no default console. Run `./build/Get-DattoEDRSpec.ps1` to download the online spec as `docs/DattoEDR-<version>.json` (a different file with the same name is first copied to `build/Archive`), then run `./build/New-PublicFunctions.ps1`. The generator & the compare script always use the newest (highest version) `DattoEDR-<version>.json` file in `docs`.

**Live tests** make real, read-only GET requests. They are excluded unless the following environment variables are set and the `Live` tag is included:

```posh
$env:DATTOEDR_BASE_URI  = 'https://your-console.infocyte.com'
$env:DATTOEDR_API_KEY   = 'your-api-token'
./build/Invoke-PesterTests.ps1 -Version 1.1.0 -BuildTarget built -IncludeTag Live -ExcludeTag Online
```

### Upgrading from 1.0.0

Version 1.1.0 has no breaking changes, every function, alias, & parameter of 1.0.0 still exists.

- The recommended environment variable names are now `DATTOEDR_BASE_URI` & `DATTOEDR_API_KEY`. The 1.0.0 names `DattoEDR_BASE_URI` & `DattoEDR_API_KEY` keep working as a fallback.
- The `<FunctionName>_Parameters` debug variable is now also set when a write function is called with `-WhatIf`.
- The help of the generated functions no longer repeats the summary of an endpoint.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

---

## Contributing

Contributions are what makes the open-source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

If you have a suggestion that would make this better, please fork the repo and create a pull request. You can also simply open an issue with the tag "enhancement".
Don't forget to give the project a star! Thanks again!

See the [CONTRIBUTING](https://github.com/Celerium/Celerium.DattoEDR/blob/main/.github/CONTRIBUTING.md) guide for more information about contributing.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## License

Distributed under the MIT license. See [LICENSE](https://github.com/Celerium/Celerium.DattoEDR/blob/main/LICENSE) for more information.

[![GitHub_License][GitHub_License-shield]][GitHub_License-url]

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- MARKDOWN LINKS & IMAGES -->
<!-- https://www.markdownguide.org/basic-syntax/#reference-style-links -->

[CI-shield]:                        https://img.shields.io/github/actions/workflow/status/Celerium/Celerium.DattoEDR/ci.yml?style=for-the-badge&label=CI
[CI-url]:                           https://github.com/Celerium/Celerium.DattoEDR/actions/workflows/ci.yml

[GitHub_Pages-shield]:              https://img.shields.io/github/actions/workflow/status/celerium/Celerium.DattoEDR/pages%2Fpages-build-deployment?style=for-the-badge&label=GitHub%20Pages
[GitHub_Pages-url]:                 https://github.com/Celerium/Celerium.DattoEDR/actions/workflows/pages/pages-build-deployment

[GitHub_License-shield]:            https://img.shields.io/github/license/celerium/Celerium.DattoEDR?style=for-the-badge
[GitHub_License-url]:               https://github.com/Celerium/Celerium.DattoEDR/blob/main/LICENSE

[PoshGallery_Version-shield]:       https://img.shields.io/powershellgallery/v/Celerium.DattoEDR?include_prereleases&style=for-the-badge
[PoshGallery_Version-url]:          https://www.powershellgallery.com/packages/Celerium.DattoEDR

[PoshGallery_Platforms-shield]:     https://img.shields.io/powershellgallery/p/Celerium.DattoEDR?style=for-the-badge
[PoshGallery_Platforms-url]:        https://www.powershellgallery.com/packages/Celerium.DattoEDR

[PoshGallery_Downloads-shield]:     https://img.shields.io/powershellgallery/dt/Celerium.DattoEDR?style=for-the-badge
[PoshGallery_Downloads-url]:        https://www.powershellgallery.com/packages/Celerium.DattoEDR

[codeSize-shield]:                  https://img.shields.io/github/repo-size/celerium/Celerium.DattoEDR?style=for-the-badge
[codeSize-url]:                     https://github.com/Celerium/Celerium.DattoEDR

[contributors-shield]:              https://img.shields.io/github/contributors/celerium/Celerium.DattoEDR?style=for-the-badge
[contributors-url]:                 https://github.com/Celerium/Celerium.DattoEDR/graphs/contributors

[forks-shield]:                     https://img.shields.io/github/forks/celerium/Celerium.DattoEDR?style=for-the-badge
[forks-url]:                        https://github.com/Celerium/Celerium.DattoEDR/network/members

[stars-shield]:                     https://img.shields.io/github/stars/celerium/Celerium.DattoEDR?style=for-the-badge
[stars-url]:                        https://github.com/Celerium/Celerium.DattoEDR/stargazers

[issues-shield]:                    https://img.shields.io/github/issues/Celerium/Celerium.DattoEDR?style=for-the-badge
[issues-url]:                       https://github.com/Celerium/Celerium.DattoEDR/issues
