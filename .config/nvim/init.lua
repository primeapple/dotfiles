require('toni.options')
require('toni.mappings')
require('toni.autocmds')

local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
    local out = vim.fn.system({ 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { 'Failed to clone lazy.nvim:\n', 'ErrorMsg' },
            { out, 'WarningMsg' },
            { '\nPress any key to exit...' },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

-- disable built in plugins
local disabled_built_ins = {
    'netrw',
    'netrwPlugin',
    'netrwSettings',
    'netrwFileHandlers',
    'gzip',
    'zip',
    'zipPlugin',
    'tar',
    'tarPlugin',
    'getscript',
    'getscriptPlugin',
    'vimball',
    'vimballPlugin',
    '2html_plugin',
    'logipat',
    'rrhelper',
    'spellfile_plugin',
}

require('lazy').setup('plugins', {
    checker = {
        enabled = false,
        check_pinned = true,
    },
    change_detection = {
        enabled = false,
    },
    defaults = {
        lazy = true,
    },
    dev = {
        path = '~/git',
    },
    performance = {
        rtp = {
            disabled_plugins = disabled_built_ins,
        },
    },
    rocks = {
        -- enabled = vim.fn.executable('luarocks') == 1,
        -- for now lazy requires lua 5.1, disable luarocks so far:
        -- https://github.com/folke/lazy.nvim/issues/1570
        enabled = false,
    },
})
