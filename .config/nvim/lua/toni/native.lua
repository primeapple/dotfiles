local dir = vim.fn.stdpath('config') .. '/lua/toni/native'
for name, type in vim.fs.dir(dir) do
    if type == 'file' and name:match('^.+%.lua$') then
        require('toni.native.' .. name:gsub('%.lua$', ''))
    end
end
