local c = require('config')
c['HIDE_BROWSER'] = true

local r = require('renderer')
local p = require('parser')

local d = require('data')

r.currentPage = 'todo'
r.currentMD = ''
r.currentLUA = ''

local M = {}
M.dataKey = 'todo'
M.newItem = ''

local data = d.loadData(M.dataKey)

function M.addAllItems()
    for i = 1, #data do
        local item = data[i]
        local funcName = 'clickItem'..i

        r.currentMD = r.currentMD..('\\btn{x}{%s} %s\n'):format(funcName, item)
        M[funcName] = function() M.pressButton(i) end
    end
end

function M.pressButton(idx)
    table.remove(data, idx)
    d.saveData(M.dataKey, data)
    M.resetScreen()
end

function M.addNewItem()
    table.insert(data, M.newItem)
    d.saveData(M.dataKey, data)
    M.resetScreen()
end

function M.resetScreen()
    M.newItem = ''
    r.currentMD = 'TODO\n'
    r.currentMD = r.currentMD..'\\input{newItem}{addNewItem}{placeholder=Add new item}\n\n'
    M.addAllItems()
end

p.handleInit('white', 'black')
M.resetScreen()

p.script = M
r.main()
