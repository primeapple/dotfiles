local api = vim.api

local ns = api.nvim_create_namespace('toni.visual-whitespace')
local group = api.nvim_create_augroup('toni.visual-whitespace', { clear = true })

api.nvim_set_hl(0, 'VisualWhitespace', { default = true, link = 'NonText' })

local function is_visual()
    local mode = vim.fn.mode()
    return mode == 'v' or mode == 'V' or mode == '\22'
end

local function render()
    api.nvim_buf_clear_namespace(0, ns, 0, -1)
    if not is_visual() then
        return
    end
    local mode = vim.fn.mode()
    local start = vim.fn.getpos('v')
    local end_pos = vim.fn.getcurpos()
    local from = { start[2], start[3] }
    local to = { end_pos[2], end_pos[3] }
    if from[1] > to[1] or (from[1] == to[1] and from[2] > to[2]) then
        from, to = to, from
    end
    for lnum = from[1], to[1] do
        local line = vim.fn.getline(lnum)
        local start_col, end_col
        if mode == 'V' then
            start_col, end_col = 1, #line
        elseif mode == '\22' then
            start_col = math.min(from[2], to[2])
            end_col = math.max(from[2], to[2])
        elseif lnum == from[1] and lnum == to[1] then
            start_col, end_col = from[2], to[2]
        elseif lnum == from[1] then
            start_col, end_col = from[2], #line
        elseif lnum == to[1] then
            start_col, end_col = 1, to[2]
        else
            start_col, end_col = 1, #line
        end
        local col = start_col
        while col <= math.min(end_col, #line) do
            if line:sub(col, col):find('%s') then
                local run_end = col
                while run_end <= math.min(end_col, #line) and line:sub(run_end, run_end):find('%s') do
                    run_end = run_end + 1
                end
                api.nvim_buf_set_extmark(0, ns, lnum - 1, col - 1, {
                    virt_text = { { string.rep('·', run_end - col), 'VisualWhitespace' } },
                    virt_text_pos = 'overlay',
                })
                col = run_end
            else
                col = col + 1
            end
        end
    end
end

api.nvim_create_autocmd('ModeChanged', {
    group = group,
    callback = render,
})
api.nvim_create_autocmd('CursorMoved', {
    group = group,
    callback = function()
        if is_visual() then
            render()
        else
            api.nvim_buf_clear_namespace(0, ns, 0, -1)
        end
    end,
})

vim.keymap.set('n', 'V', 'vg_', { desc = 'Visual line to end of line' })
vim.keymap.set('n', 'vv', 'V', { desc = 'Visual line' })
