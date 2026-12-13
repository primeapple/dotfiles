local is_workstation = require('toni.utils').is_workstation

-- camelCase / snake_case aware motions (replace chaoren/vim-wordmotion)
local subword_start = [[\v(<[A-Z][a-z0-9]*>|<[A-Z]+([a-z0-9])@!|<[a-z0-9]+>|<_+>|<[^A-Za-z0-9_])]]
local subword_end = [[\v([a-z0-9]+|[A-Z][a-z0-9]*|[A-Z]+|_+|[^A-Za-z0-9_])>]]
local jump_modes = { 'n', 'o', 'x' }
vim.keymap.set(jump_modes, '<leader>w', function()
    vim.fn.search(subword_start, 'W')
end, { desc = 'Next subword' })
vim.keymap.set(jump_modes, '<leader>b', function()
    vim.fn.search(subword_start, 'bW')
end, { desc = 'Previous subword' })
vim.keymap.set(jump_modes, '<leader>e', function()
    vim.fn.search(subword_end, 'W')
end, { desc = 'End of subword' })
vim.keymap.set(jump_modes, '<leader>ge', function()
    vim.fn.search(subword_end, 'bW')
end, { desc = 'End of previous subword' })
-- aw/iw come from mini.ai's built-in word textobject
vim.keymap.set({ 'o', 'x' }, '<leader>aw', 'aw', { desc = 'Around word' })
vim.keymap.set({ 'o', 'x' }, '<leader>iw', 'iw', { desc = 'Inside word' })

return {
    -------------------- EDITING --------------------
    {
        'andymass/vim-matchup',
        event = 'VeryLazy',
        ---@type matchup.Config
        opts = {
            matchparen = {
                offscreen = {
                    method = 'popup',
                },
            },
            treesitter = {
                stopline = 500,
            },
        },
    },
    {
        'windwp/nvim-ts-autotag',
        event = { 'BufReadPre', 'BufNewFile' },
        config = true,
    },

    -------------------- NAVIGATION --------------------
    {
        'rgroli/other.nvim',
        keys = { 'gp', 'gP' },
        config = function()
            local map = require('toni.utils').map
            require('other-nvim').setup({
                mappings = {
                    'golang',
                    'react',
                },
            })
            map('n', 'gp', '<Nop>')
            map('n', 'gP', '<cmd>Other<CR>')
            local context_mappings = {
                c = 'component',
                i = 'implementation',
                h = 'html',
                s = 'scss',
                e = 'service',
                t = 'test',
                v = 'view',
            }
            for letter, context in pairs(context_mappings) do
                -- gp${lowerLetter} opens other in current window
                map('n', 'gp' .. letter, '<cmd>:Other ' .. context .. '<CR>')
                -- gp${upperLetter} opens other in vertical split
                map('n', 'gp' .. string.upper(letter), '<cmd>:OtherVSplit ' .. context .. '<CR>')
            end
        end,
    },
    {
        'cbochs/grapple.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        cmd = 'Grapple',
        keys = {
            {
                'gh',
                function()
                    if vim.v.count > 0 then
                        return '<cmd>Grapple select index=' .. vim.v.count .. '<CR>'
                    else
                        if vim.bo.filetype == 'oil' then
                            local Oil = require('oil')
                            local filename = Oil.get_cursor_entry().name
                            local directory = Oil.get_current_dir()

                            local Grapple = require('grapple')
                            local Path = require('grapple.path')
                            Grapple.toggle({ path = Path.join(directory, filename) })
                        else
                            return '<cmd>Grapple toggle<cr>'
                        end
                    end
                end,
                desc = 'Grapple toggle/move tag',
                expr = true,
            },
            { 'gH', '<cmd>Grapple toggle_tags<cr>',     desc = 'Grapple open tags window' },
            { ']h', '<cmd>Grapple cycle_tags next<cr>', desc = 'Grapple cycle next tag' },
            { '[h', '<cmd>Grapple cycle_tags prev<cr>', desc = 'Grapple cycle previous tag' },
        },
        opts = {
            scope = 'git_branch',
        },
    },

    -------------------- MOVEMENTS --------------------
    {
        'folke/flash.nvim',
        event = 'VeryLazy',
        ---@type Flash.Config
        opts = {
            modes = {
                search = {
                    enabled = false,
                },
                char = {
                    enabled = false,
                },
            },
        },
        keys = {
            {
                's',
                mode = { 'n', 'x', 'o' },
                function()
                    require('flash').jump()
                end,
                desc = 'Flash',
            },
            {
                'S',
                mode = { 'n', 'x', 'o' },
                function()
                    require('flash').treesitter()
                end,
                desc = 'Flash Treesitter',
            },
        },
    },

    -------------------- APPEARANCE --------------------
    {
        'karb94/neoscroll.nvim',
        cond = is_workstation,
        keys = { '<C-u>', '<C-d>', '<C-b>', '<C-f>', '<C-y>', '<C-e>', 'zt', 'zz', 'zb' },
        config = true,
    },
    {
        "catgoose/nvim-colorizer.lua",
        event = "BufReadPre",
        opts = {
            options = {
                parsers = {
                    css = true,
                    names = {
                        enable = false,
                    },
                },
            },
        },
    },
    -- TODO pin to hash
    {
        'mcauley-penney/visual-whitespace.nvim',
        keys = { 'v', '<C-v>', { 'V', 'vg_' }, { 'vv', 'V' } },
        config = true,
    },
    -- TODO pin to hash
    {
        'jake-stewart/auto-cmdheight.nvim',
        lazy = false,
        config = true,
    },
    {
        'shortcuts/no-neck-pain.nvim',
        lazy = false,
        -- This plugin breaks when used together with snacks.picker
        -- disabled until https://github.com/shortcuts/no-neck-pain.nvim/issues/511 is fixed
        enabled = false,
        keys = { { 'yop', '<cmd>NoNeckPain<cr>' } },
        version = '*',
        opts = {
            autocmds = {
                enableOnVimEnter = true,
            },
            width = 200,
        },
        config = true,
    },

    -------------------- MISC --------------------
    -- TODO use option `winfixbuf` for specific buffers
    {
        'stevearc/stickybuf.nvim',
        event = 'BufReadPre',
        opts = {},
    },
    -- TODO pin to hash
    {
        'Aasim-A/scrollEOF.nvim',
        event = { 'CursorMoved', 'WinScrolled' },
        opts = {},
    },
    {
        'chrishrb/gx.nvim',
        keys = { { 'gx', '<cmd>Browse<cr>', mode = { 'n', 'x' } } },
        cmd = { 'Browse' },
        init = function()
            vim.g.netrw_nogx = 1 -- disable netrw gx
        end,
        config = true,
    },
    {
        'wakatime/vim-wakatime',
        enabled = false,
        -- check if `~/.wakatime.cfg` exists
        cond = function()
            local homedir = os.getenv('HOME') or ''
            local filepath = homedir .. '/' .. '.wakatime.cfg'
            local f = io.open(filepath, 'r')
            if f then
                f:close()
                return true
            else
                return false
            end
        end,
        event = 'VeryLazy',
    },
}
