local api = vim.api

local group = api.nvim_create_augroup('toni.cmdheight', { clear = true })
local nsid = api.nvim_create_namespace('toni.cmdheight')
local timer = assert(vim.uv.new_timer())

local function clear_hide()
    vim.on_key(nil, nsid)
    timer:stop()
end

local function hide()
    clear_hide()
    vim.o.cmdheight = 0
end

local function schedule_hide()
    clear_hide()
    vim.on_key(function()
        hide()
    end, nsid)
    timer:start(5000, 0, vim.schedule_wrap(hide))
end

local function raise()
    clear_hide()
    vim.o.cmdheight = 1
end

api.nvim_create_autocmd('CmdlineEnter', {
    group = group,
    callback = raise,
})
api.nvim_create_autocmd('CmdlineLeave', {
    group = group,
    callback = function()
        if vim.v.event.abort then
            hide()
        else
            raise()
            schedule_hide()
        end
    end,
})

local echo = api.nvim_echo
api.nvim_echo = function(...)
    raise()
    schedule_hide()
    return echo(...)
end

if vim.notify then
    local notify = vim.notify
    vim.notify = function(...)
        raise()
        schedule_hide()
        return notify(...)
    end
end
