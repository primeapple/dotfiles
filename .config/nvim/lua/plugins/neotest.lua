local with_pre_save = require('toni.utils').with_pre_save

return {
    {
        'nvim-neotest/neotest',
        dependencies = {
            'nvim-neotest/nvim-nio',
            'nvim-lua/plenary.nvim',
            'nvim-neotest/neotest-jest',
            'nvim-treesitter/nvim-treesitter',
            'marilari88/neotest-vitest',
            'mfussenegger/nvim-dap',
            {
                'fredrikaverpil/neotest-golang',
                version = '*',
                build = function()
                    vim.system({ 'go', 'install', 'gotest.tools/gotestsum@latest' }):wait()
                end,
            },
        },
        cond = require('toni.utils').is_workstation,
        keys = {
            {
                '<leader>rn',
                with_pre_save(function()
                    require('neotest').run.run()
                end),
            },
            {
                '<leader>rf',
                with_pre_save(function()
                    require('neotest').run.run(vim.fn.expand('%'))
                end),
            },
            {
                '<leader>rr',
                with_pre_save(function()
                    require('neotest').run.run_last()
                end),
            },
            {
                '<leader>rd',
                with_pre_save(function()
                    require('neotest').run.run_last({ strategy = 'dap' })
                end),
            },
            {
                '<leader>rs',
                function()
                    require('neotest').summary.toggle()
                end,
            },
            {
                '<leader>ro',
                function()
                    require('neotest').output.open({ enter = true })
                end,
            },
            {
                '[r',
                function()
                    require('neotest').jump.prev({ status = 'failed' })
                end,
            },
            {
                ']r',
                function()
                    require('neotest').jump.next({ status = 'failed' })
                end,
            },
            {
                '<leader>R',
                function()
                    require('neotest').run.stop()
                end,
            },
        },
        config = function()
            -- neotest refreshes the focused test on CursorHold, which fires after
            -- 'updatetime'. Keep it snappy without FixCursorHold.nvim (obsolete
            -- since Neovim 0.8, neovim/neovim#20198); the plugin only decoupled
            -- this from swap-file writes, which we accept here.
            vim.o.updatetime = 250
            require('neotest').setup({
                adapters = {
                    require('neotest-jest')({
                        jestConfigFile = 'jest.config.js',
                        env = { CI = true },
                    }),
                    require('neotest-vitest')({
                        vitestCommand = 'npx vitest',
                    }),
                    require('neotest-golang')({
                        runner = 'gotestsum'
                    }),
                },
                -- only parse the current file
                discovery = {
                    enabled = false,
                    concurrent = 1,
                },
                quickfix = {
                    enabled = false,
                    open = false,
                },
                status = {
                    enabled = true,
                    virtual_text = false,
                    signs = true,
                },
            })
        end,
    },
}
