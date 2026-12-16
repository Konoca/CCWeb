local M = {}

local p = require('parser')
local r = require('renderer')
local c = require('config')
local d = require('data')

M.dataKey = 'todo'
M.newItem = ''
local data = {}
local initialMD = ''

function M.pressButton(idx)
    table.remove(data, idx)
    d.saveData(M.dataKey, data)
end

function M.addNewItem()
    table.insert(data, M.newItem)
    d.saveData(M.dataKey, data)
    M.newItem = ''
end

-- only runs once, runs when user opens page
function M.OnLoad()
    initialMD = r.currentMD
    data = d.loadData(M.dataKey)

    if data == nil then
        data = {}
    end
end

-- runs every time before page is (re)rendered
function M.PreRender()
    M.newItem = ''
    r.currentMD = initialMD

    for i = 1, #data do
        local item = data[i]
        local funcName = 'clickItem'..i

        r.currentMD = r.currentMD..('\\btn{x}{%s} %s\n'):format(funcName, item)
        M[funcName] = function() M.pressButton(i) end
    end
end

-- runs every time after page is (re)rendered
function M.PostRender()
end

-- only runs once, runs when user leaves page
function M.OnUnload()
end

-- runs every time an event occurs
function M.OnEvent(event, p1, p2, p3)
end

return M
