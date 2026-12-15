local M = {}

local storage = peripheral.find('nbtStorage')


function M.getFilePath(key)
    return 'apps/data/'..key..'.data'
end

function M.loadData(key)
    if storage ~= nil then
        local nbt = storage.read()
        return nbt[key]
    end

    local filePath = M.getFilePath(key)

    if not fs.exists(filePath) then
        return {}
    end

    local file = fs.open(filePath, 'r')
    local contents = file.readAll()
    file.close()

    if contents == nil then
        return {}
    end

    local data = textutils.unserialize(contents)
    if data == nil then
        return {}
    end

    return data
end

function M.saveData(key, data)
    if storage ~= nil then
        local nbt = storage.read()
        nbt[key] = data
        storage.writeTable(nbt)
        return
    end

    local filePath = M.getFilePath(key)
    local serialData = textutils.serialize(contents)

    local file = fs.open(filePath, 'w')
    file.write(serialdata)
    file.close()
end

return M
