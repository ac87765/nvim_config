-- 放到你的 clangd 配置里
vim.lsp.config['clangd'] = {
    cmd = { 'clangd' },
    ft = { 'c', 'cpp', 'objc', 'objcpp', 'cuda', 'proto' },
    root = {
        '.clangd', '.clang-tidy', '.clang-format',
        'compile_commands.json', 'compile_flags.txt',
        'configure.ac', 'meson.build', 'build.ninja',
    },

    -- 关键：在 LSP attach 后针对当前 buffer 调整缩进行为
    on_attach = function(_, bufnr)
        local ft = vim.bo[bufnr].filetype
        -- 只在这些语言上改（防止误伤 proto 等）
        local ok = { c = true, cpp = true, objc = true, objcpp = true, cuda = true }
        if not ok[ft] then return end

        -- 切换到目标 buffer 环境，设置 buffer-local 选项
        vim.api.nvim_buf_call(bufnr, function()
            pcall(function() vim.opt_local.cinkeys:remove(':') end)
        end)

        local map = function(lhs, rhs, desc)
            vim.keymap.set('n', lhs, rhs, { buffer = bufnr, desc = desc })
        end
        map('<leader>q', function()
                vim.diagnostic.setqflist(); vim.cmd('copen')
            end,
            'Open Problems in Quickfix')
    end,
}
