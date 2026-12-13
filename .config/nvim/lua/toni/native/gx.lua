local function target()
    local mode = vim.fn.mode()
    if mode == 'v' or mode == 'V' or mode == '\22' then
        local lines = vim.fn.getregion(vim.fn.getpos('v'), vim.fn.getcurpos(), { type = mode })
        local text = table.concat(vim.tbl_map(function(line)
            return vim.trim(line)
        end, lines), ' ')
        if text ~= '' then
            return text, true
        end
    end
    local ok, cfile = pcall(vim.fn.expand, '<cfile>')
    if not ok or cfile == '' then
        return nil
    end
    return cfile, false
end

vim.keymap.set({ 'n', 'x' }, 'gx', function()
    local t, from_selection = target()
    if t == nil then
        return
    end
    if from_selection or t:match('^[%w+.-]+://%S+$') or vim.fn.filereadable(t) == 1 or vim.fn.isdirectory(t) == 1 then
        vim.ui.open(t)
    end
end, { desc = 'Open URL or file' })
