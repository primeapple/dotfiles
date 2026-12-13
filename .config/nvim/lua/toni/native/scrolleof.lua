local api = vim.api
local group = api.nvim_create_augroup('toni.scrolleof', { clear = true })

local disabled = false

local function check(args)
    if disabled then
        return
    end
    local win = api.nvim_get_current_win()
    if api.nvim_win_get_config(win).relative ~= '' then
        return
    end
    if args.event == 'WinScrolled' and args.match ~= tostring(win) then
        return
    end
    local distance = vim.fn.winheight(win) - vim.fn.winline()
    local scrolloff = vim.wo[win].scrolloff
    if distance < scrolloff then
        local view = vim.fn.winsaveview()
        vim.fn.winrestview({
            skipcol = 0,
            topline = view.topline + scrolloff - distance,
        })
    end
end

api.nvim_create_autocmd('InsertEnter', { group = group, callback = function()
    disabled = true
end })
api.nvim_create_autocmd('InsertLeave', { group = group, callback = function()
    disabled = false
end })
api.nvim_create_autocmd({ 'CursorMoved', 'WinScrolled' }, { group = group, callback = check })
