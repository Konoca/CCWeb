local config = require('/config')

-- local INIT_APP = config['AUTOSTART']
--
-- if INIT_APP == nil or INIT_APP == '' then
--     return
-- end
--
-- local function fileExists(filePath)
--     local f = io.open(filePath, 'r')
--     if f ~= nil then
--         io.close(f)
--         return true
--     end
--     return false
-- end
--
-- if not fileExists(INIT_APP) then
--     printError('Invalid autostart app')
--     return
-- end
--
-- require('/'..INIT_APP)

local AUTOSTART = config['AUTOSTART']

if AUTOSTART == nil or not AUTOSTART then
    return
end

shell.setDir('/')
require('web')
