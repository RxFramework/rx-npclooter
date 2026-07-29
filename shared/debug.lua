Debug = {}

local function log(side, msg)
    if not Config.Debug.Enabled then return end
    print(('%s [%s] %s'):format(Config.Debug.Prefix, side, msg))
end

function Debug.Client(msg)
    if Config.Debug.Client then
        log('CLIENT', msg)
    end
end

function Debug.Server(msg)
    if Config.Debug.Server then
        log('SERVER', msg)
    end
end
