function ConvertFrom-TomlModel ($Value) {
    # The leading commas stop PowerShell from unrolling empty and single item arrays.
    if ($Value -is [Tomlyn.Model.TomlTable]) {
        $hash = @{}
        foreach ($pair in $Value.GetEnumerator()) {
            $hash[$pair.Key] = ConvertFrom-TomlModel $pair.Value
        }
        return $hash
    }

    if ($Value -is [Tomlyn.Model.TomlTableArray]) {
        $list = [Collections.Generic.List[Object]]::new()
        foreach ($table in $Value) { $list.Add((ConvertFrom-TomlModel $table)) }
        return , $list
    }

    if ($Value -is [Tomlyn.Model.TomlArray]) {
        $array = [object[]]::new($Value.Count)
        for ($i = 0; $i -lt $array.Length; $i++) { $array[$i] = ConvertFrom-TomlModel $Value[$i] }
        return , $array
    }

    $Value
}
