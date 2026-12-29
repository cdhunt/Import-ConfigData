function ConvertFrom-PSCustomObject ($Object) {
    if ($Object -is [System.Management.Automation.PSCustomObject]) {
        $hash = @{}
        foreach ($property in $Object.PSObject.Properties) {
            $hash[$property.Name] = ConvertFrom-PSCustomObject $property.Value
        }
        return $hash
    }

    if ($Object -is [array]) {
        $array = [object[]]::new($Object.Length)
        for ($i = 0; $i -lt $array.Length; $i++) { $array[$i] = ConvertFrom-PSCustomObject $Object[$i] }
        # The leading comma stops PowerShell from unrolling empty and single item arrays.
        return , $array
    }

    $Object
}
