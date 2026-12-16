local config = require('/config')

local AUTOSTART = config['AUTOSTART']

if AUTOSTART == nil or not AUTOSTART then
    return
end

package.path = package.path..';/?.lua'
require('web')
