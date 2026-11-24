-- SPDX-License-Identifier: Apache-2.0
local M = {}
local mode = 'human'

function M.set_mode(value)
    assert(value == 'human' or value == 'agentic', 'mode must be human or agentic')
    mode = value
    vim.lsp.config('zibra', { init_options = { mode = mode } })
    for _, client in ipairs(vim.lsp.get_clients({ name = 'zibra' })) do
        client.config.settings = { zibra = { mode = mode } }
        client:notify('workspace/didChangeConfiguration', { settings = client.config.settings })
    end
end

function M.review()
    for _, client in ipairs(vim.lsp.get_clients({ name = 'zibra' })) do
        client:request('workspace/executeCommand', { command = 'zibra.review' }, function(err)
            if err then vim.notify('Zibra: ' .. err.message, vim.log.levels.ERROR) end
        end)
    end
end

function M.setup(options)
    assert(vim.fn.has('nvim-0.11') == 1, 'Zibra requires Neovim 0.11 or newer')
    options = options or {}
    mode = options.mode or 'human'
    assert(mode == 'human' or mode == 'agentic', 'mode must be human or agentic')
    vim.lsp.config('zibra', {
        cmd = options.cmd or { 'zibra-lsp', '--stdio' },
        filetypes = {
            'c', 'cpp', 'cuda', 'objc', 'objcpp', 'zig', 'ada',
            'odin', 'rust', 'go', 'd', 'java', 'cs', 'kotlin',
            'swift', 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'python',
        },
        root_markers = { '.git', 'build.zig', 'compile_commands.json' },
        init_options = { mode = mode },
        settings = { zibra = { mode = mode } },
        flags = { debounce_text_changes = 200 },
        handlers = {
            ['zibra/status'] = function(err, result, context)
                if err then return end
                local client = vim.lsp.get_client_by_id(context.client_id)
                if client then client.zibra_status = result end
            end,
        },
    })
    vim.api.nvim_create_user_command('ZibraHuman', function() M.set_mode('human') end, {})
    vim.api.nvim_create_user_command('ZibraAgentic', function() M.set_mode('agentic') end, {})
    vim.api.nvim_create_user_command('ZibraReview', M.review, {})
    vim.api.nvim_create_user_command('ZibraStatus', function()
        for _, client in ipairs(vim.lsp.get_clients({ name = 'zibra' })) do
            vim.notify(vim.inspect(client.zibra_status or { mode = mode }))
        end
    end, {})
    vim.lsp.enable('zibra')
end

return M
