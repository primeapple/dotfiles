local START = [==[\v(^[A-Za-z0-9_]|[a-z0-9]@<=[A-Z]|([A-Z][A-Z])@<=[a-z]|[A-Za-z0-9]@<=_|_@<=[A-Za-z0-9]|[A-Za-z0-9_]@<![A-Za-z0-9_])]==]
local END = [==[\v([a-z0-9][A-Z]@=|[A-Z]@<=[A-Z][a-z]@=|[A-Za-z0-9]_@=|_[A-Za-z0-9]@=|[A-Za-z0-9_]([^A-Za-z0-9_]|$)@=)]==]

local M = {}

local function forward(pattern)
    for _ = 1, vim.v.count1 do
        vim.fn.search(pattern, 'W')
    end
end

local function backward(pattern)
    for _ = 1, vim.v.count1 do
        vim.fn.search(pattern, 'bW')
    end
end

local modes = { 'n', 'x', 'o' }
vim.keymap.set(modes, '<leader>w', function()
    forward(START)
end, { desc = 'Subword start' })
vim.keymap.set(modes, '<leader>b', function()
    backward(START)
end, { desc = 'Previous subword start' })
vim.keymap.set(modes, '<leader>e', function()
    forward(END)
end, { desc = 'Subword end' })
vim.keymap.set(modes, '<leader>ge', function()
    backward(END)
end, { desc = 'Previous subword end' })
vim.keymap.set({ 'o', 'x' }, '<leader>aw', 'as', { desc = 'Around subword' })
vim.keymap.set({ 'o', 'x' }, '<leader>iw', 'is', { desc = 'Inside subword' })

function M.ai_spec()
    local win = vim.api.nvim_get_current_win()
    local cursor = vim.api.nvim_win_get_cursor(win)
    local to = vim.fn.searchpos(END, 'cW')
    if to[1] == 0 then
        vim.api.nvim_win_set_cursor(win, cursor)
        return nil
    end
    local from = vim.fn.searchpos(START, 'bW')
    vim.api.nvim_win_set_cursor(win, cursor)
    if from[1] == 0 then
        return nil
    end
    return {
        from = { line = from[1], col = from[2] },
        to = { line = to[1], col = to[2] },
    }
end

return M
