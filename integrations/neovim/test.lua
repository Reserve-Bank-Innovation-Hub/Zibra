-- SPDX-License-Identifier: Apache-2.0
-- Run from the repository root: nvim --headless -u NONE -l integrations/neovim/test.lua
local root = vim.fn.getcwd()
vim.opt.runtimepath:append(root .. '/integrations/neovim')
require('zibra').setup({ cmd = { root .. '/zig-out/bin/zibra-lsp', '--stdio' } })
local file = vim.fn.tempname() .. '.zig'
local lines = {}
for index = 1, 25 do
    lines[index] = string.format('const value_%d = allocator.alloc(u8, %d);', index, index)
end
vim.fn.writefile(lines, file)
local ok, failure = pcall(function()
    vim.cmd.edit(vim.fn.fnameescape(file))
    vim.bo.filetype = 'zig'
    local function count(expected)
        assert(vim.wait(15000, function()
            return #vim.diagnostic.get(0) == expected
        end, 50), 'Expected ' .. expected .. ' diagnostics, got ' .. #vim.diagnostic.get(0))
    end
    count(10)
    vim.cmd.ZibraAgentic()
    count(25)
    vim.cmd.ZibraHuman()
    count(10)
    vim.api.nvim_buf_set_lines(0, 0, 1, false, { '// allocation removed' })
    count(9)
    assert(#vim.fn.readfile(file) == 25, 'Analysis must not rewrite the file on disk')
    print('Neovim: attach, 10/25 mode switch, and fixed-batch 9 after unsaved edit passed')
end)
for _, client in ipairs(vim.lsp.get_clients({ name = 'zibra' })) do client:stop() end
vim.wait(2000, function() return #vim.lsp.get_clients({ name = 'zibra' }) == 0 end, 20)
vim.fn.delete(file)
if not ok then
    io.stderr:write(tostring(failure) .. '\n')
    vim.cmd('cquit 1')
end
vim.cmd('qa!')
