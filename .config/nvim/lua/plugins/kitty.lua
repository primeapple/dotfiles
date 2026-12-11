local is_kitty = require('toni.utils').is_kitty

return {
    {
        'mikesmithgh/kitty-scrollback.nvim',
        cond = is_kitty,
        cmd = { 'KittyScrollbackGenerateKittens', 'KittyScrollbackCheckHealth', 'KittyScrollbackGenerateCommandLineEditing' },
        event = { 'User KittyScrollbackLaunch' },
        version = '*', -- latest stable version, may have breaking changes if major version changed
        config = true
    },
    {
        'smart-splits-nvim/smart-splits.nvim',
        lazy = false,
        keys = {
            {
                '<C-Left>',
                function()
                    require('smart-splits').move_cursor_left()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-h>',
                function()
                    require('smart-splits').move_cursor_left()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-Right>',
                function()
                    require('smart-splits').move_cursor_right()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-l>',
                function()
                    require('smart-splits').move_cursor_right()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-Up>',
                function()
                    require('smart-splits').move_cursor_up()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-k>',
                function()
                    require('smart-splits').move_cursor_up()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-Down>',
                function()
                    require('smart-splits').move_cursor_down()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-j>',
                function()
                    require('smart-splits').move_cursor_down()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<A-Left>',
                function()
                    require('smart-splits').resize_left()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<A-h>',
                function()
                    require('smart-splits').resize_left()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<A-Right>',
                function()
                    require('smart-splits').resize_right()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<A-l>',
                function()
                    require('smart-splits').resize_right()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<A-Up>',
                function()
                    require('smart-splits').resize_up()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<A-k>',
                function()
                    require('smart-splits').resize_up()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<A-Down>',
                function()
                    require('smart-splits').resize_down()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<A-j>',
                function()
                    require('smart-splits').resize_down()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-A-Left>',
                function()
                    require('smart-splits').swap_buf_left()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-A-h>',
                function()
                    require('smart-splits').swap_buf_left()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-A-Right>',
                function()
                    require('smart-splits').swap_buf_right()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-A-l>',
                function()
                    require('smart-splits').swap_buf_right()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-A-Up>',
                function()
                    require('smart-splits').swap_buf_up()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-A-k>',
                function()
                    require('smart-splits').swap_buf_up()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-A-Down>',
                function()
                    require('smart-splits').swap_buf_down()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
            {
                '<C-A-j>',
                function()
                    require('smart-splits').swap_buf_down()
                end,
                mode = { 'n', 'i', 'x', 't' },
            },
        },
        build = './kitty/install-kittens.bash',
        opts = function()
            local block = vim.env.REX_BLOCK
            if not block or block == '' or vim.fn.executable('rex') ~= 1
                or vim.env.HERDR_ENV or vim.env.TMUX or vim.env.ZELLIJ then
                return {}
            end

            return {
                at_edge = function(ctx)
                    local result = vim.system({ 'rex', '--autostart=false', 'focus', '-s', block, ctx.direction },
                        { text = true }):wait(1000)
                    if result.code ~= 0 then
                        vim.notify(vim.trim(result.stderr), vim.log.levels.WARN)
                    end
                end,
            }
        end,
    }
}
