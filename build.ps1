#! /usr/bin/pwsh
#Requires -Version 7.6

<#
.SYNOPSIS
    Builds, tests and publishes Import-ConfigData with bob.builder.
.EXAMPLE
    ./build.ps1 Build, Test
#>
[CmdletBinding()]
param (
    # Version, Changelog, Module, Clean, Build, Test, Docs or Publish
    [Parameter(Position = 0)]
    [string[]] $Target = 'Build',

    # The default comes from nbgv, if it is installed
    [version] $Version,

    [string] $Prerelease,

    # Test or publish the module in publish/, instead of assembling it
    [switch] $Prebuilt,

    # Runs the tests in another shell: powershell for Windows PowerShell 5.1
    [string] $TestShell,

    [string] $Progress = 'Auto'
)

if (!(Get-Module bob.builder -ListAvailable | Where-Object { $_.Version -ge '1.1' -and $_.Version -lt '2.0' })) {
    Install-PSResource -Name bob.builder -Version '[1.1,2.0)' -Repository PSGallery -TrustRepository
}
Import-Module bob.builder -MinimumVersion 1.1 -MaximumVersion 1.999.999

$PSBoundParameters.Remove('Target') | Out-Null
Invoke-ModuleBuild $Target @PSBoundParameters -Changelog Changelog.md -Settings @{
    Name     = 'Import-ConfigData'
    Docs     = 'docs'
    DotNet   = @{
        Project     = 'src/dotnet/dependencies.csproj'
        Destination = 'lib'
        Exclude     = '*.json', '*.pdb', 'System.Management.Automation.dll', 'dependencies.dll'
        SetVersion  = $false
    }
    Manifest = @{
        Author               = 'Chris Hunt'
        CompanyName          = 'Chris Hunt'
        Copyright            = '(c) Chris Hunt. All rights reserved.'
        CompatiblePSEditions = 'Desktop', 'Core'
        Description          = 'Load configuration data from multiple file types.'
        GUID                 = 'f46f9bd2-90f3-4007-9062-aa46d4fa2221'
        LicenseUri           = 'https://github.com/cdhunt/Import-ConfigData/blob/main/LICENSE'
        PowerShellVersion    = '5.1'
        Tags                 = 'development', 'configuration', 'settings', 'storage', 'yaml', 'toml'
        RequiredModules      = @(@{ ModuleName = 'powershell-yaml'; ModuleVersion = '0.4.7' })
    }
}
