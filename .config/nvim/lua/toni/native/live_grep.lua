return function()
    vim.ui.input({ prompt = 'Live grep args: ' }, function(input)
        if input == nil then
            return
        end
        local args = vim.split(input, '%s+', { trimempty = true })
        Snacks.picker.grep({ hidden = true, args = args })
    end)
end
