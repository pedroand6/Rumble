function table.new(original)
    local originalType = type(original)
    local copy
    if originalType == 'table' then
        copy = {}
        for originalKey, originalValue in next original, nil do
            copy[table.new(originalKey)] = table.new(originalValue)
        end
    else
        copy = original
    end
    return copy
end