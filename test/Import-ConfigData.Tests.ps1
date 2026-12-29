BeforeAll {

    Import-Module "$PSScriptRoot/../publish/Import-ConfigData" -Force

}

Describe 'ConvertFrom-PSCustomObject' {
    Context 'Object Array' {
        BeforeAll {
            . "$PSScriptRoot/../publish/Import-ConfigData/private/ConvertFrom-PSCustomObject.ps1"
        }

        AfterAll {
            Remove-Item "function:/ConvertFrom-PSCustomObject"
        }

        It 'Should return an array of two objects' {
            $sut = Get-Content -Path "$PSScriptRoot/test2/TestConfig.json" -Raw | ConvertFrom-Json
            $result = ConvertFrom-PSCustomObject $sut
            $result.ObjectArray.Count | Should -Be 2
        }

        It 'Should return an array of one object' {
            $sut = Get-Content -Path "$PSScriptRoot/test3/TestConfig.json" -Raw | ConvertFrom-Json
            $result = ConvertFrom-PSCustomObject $sut
            $result.plan.Count | Should -Be 1
        }
    }
}

Describe 'Import-ConfigData' {
    Context 'Simple Object' {
        It 'Should import a <type> file' -ForEach @(
            @{ config = "$PSScriptRoot/test1/TestConfig.psd1"; type = 'PSD1' }
            @{ config = "$PSScriptRoot/test1/TestConfig.toml"; type = 'TOML' }
            @{ config = "$PSScriptRoot/test1/TestConfig.yml"; type = 'YAML' }
            @{ config = "$PSScriptRoot/test1/TestConfig.json"; type = 'JSON' }
        ) {
            $results = Import-ConfigData -Path $config

            $results.DriveName  | Should -BeExactly 'data'
            $results | Should -BeOfType 'Hashtable'
        }
    }
    Context 'ObjectArray' {

        It 'Should import a <type> file' -ForEach @(
            @{ config = "$PSScriptRoot/test2/TestConfig.psd1"; type = 'PSD1' }
            @{ config = "$PSScriptRoot/test2/TestConfig.toml"; type = 'TOML' }
            @{ config = "$PSScriptRoot/test2/TestConfig.yml"; type = 'YAML' }
            @{ config = "$PSScriptRoot/test2/TestConfig.json"; type = 'JSON' }
        ) {
            $results = Import-ConfigData -Path $config

            $results.ObjectArray.Count | Should -Be 2
            $results.ObjectArray[0].PropertyString | Should -BeExactly 'test_value'
            $results.ObjectArray[0].PropertyInt | Should -Be 1
            $results.ObjectArray[0].PropertyBool | Should -Be $true
            $results.ObjectArray[0].PropertyList.Count | Should -Be 3
            $results.ObjectArray[0].PropertyList[0] | Should -Be 4
            $results.ObjectArray[0].PropertyList[1] | Should -Be 5
            $results.ObjectArray[0].PropertyList[2] | Should -Be 6

            $results.ObjectArray[1].PropertyString | Should -BeExactly 'test_value_2'
            $results.ObjectArray[1].PropertyInt | Should -Be 2
            $results.ObjectArray[1].PropertyBool | Should -Be $false
            $results.ObjectArray[1].PropertyList.Count | Should -Be 2
            $results.ObjectArray[1].PropertyList[0] | Should -Be "one"
            $results.ObjectArray[1].PropertyList[1] | Should -Be "two"
        }
    }
    Context 'httpunitPS Object' {
        It 'Should import a <type> file' -ForEach @(
            @{ config = "$PSScriptRoot/test3/TestConfig.psd1"; type = 'PSD1' }
            @{ config = "$PSScriptRoot/test3/TestConfig.toml"; type = 'TOML' }
            @{ config = "$PSScriptRoot/test3/TestConfig.yml"; type = 'YAML' }
            @{ config = "$PSScriptRoot/test3/TestConfig.json"; type = 'JSON' }
        ) {
            $results = Import-ConfigData -Path $config

            $results.plan.Count | Should -Be 1
            $results.plan[0]['url'] | Should -Be 'https://www.google.com'
            $results.plan[0]['timeout'] | Should -BeExactly '0:0:10'
            $results.plan[0]['headers'] | Should -BeOfType 'Hashtable'
            $results.plan[0]['code'] | Should -Be 200
            $results.plan[0]['label'] | Should -BeExactly 'google'
        }
    }
    Context 'Mixed top level values' {
        It 'Should keep every value and its shape in a <type> file' -ForEach @(
            @{ config = "$PSScriptRoot/test4/TestConfig.psd1"; type = 'PSD1' }
            @{ config = "$PSScriptRoot/test4/TestConfig.toml"; type = 'TOML' }
            @{ config = "$PSScriptRoot/test4/TestConfig.yml"; type = 'YAML' }
            @{ config = "$PSScriptRoot/test4/TestConfig.json"; type = 'JSON' }
        ) {
            $results = Import-ConfigData -Path $config

            $results.Keys.Count | Should -Be 8

            # -is, because Should unrolls arrays.
            $results['Title'] -is [string] | Should -BeTrue
            $results['Title'] | Should -BeExactly 'mixed'
            $results['Count'] -is [ValueType] | Should -BeTrue
            $results['Count'] | Should -Be 3

            $results['Empty'] -is [Collections.IList] | Should -BeTrue
            $results['Empty'].Count | Should -Be 0
            $results['Single'] -is [Collections.IList] | Should -BeTrue
            $results['Single'][0] | Should -BeExactly 'x'
            $results['Nested'].Count | Should -Be 2
            $results['Nested'][0] | Should -Be @(1, 2)
            $results['Nested'][1] -is [Collections.IList] | Should -BeTrue
            $results['Nested'][1][0] | Should -Be 3

            $results['plan'].Count | Should -Be 2
            $results['plan'][0]['label'] | Should -BeExactly 'web'
            $results['plan'][0]['ips'] -is [Collections.IList] | Should -BeTrue
            $results['plan'][0]['headers'] -is [hashtable] | Should -BeTrue
            $results['plan'][0]['headers']['Server'] | Should -BeExactly 'gws'
            $results['plan'][1]['label'] | Should -BeExactly 'api'

            $results['IPs'] -is [hashtable] | Should -BeTrue
            $results['IPs']['BASEIP'][0] | Should -BeExactly '10.0.0.'
            $results['IPs']['^(\d+)$'] | Should -Be @('BASEIP$1', '*')
            $results['Outer']['Inner']['Value'] | Should -BeTrue
        }
    }
}

AfterAll {
    Remove-Module Import-ConfigData
}