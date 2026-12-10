vim.api.nvim_create_autocmd('FileType', {
    callback = function(args)
        -- Only enable if a Tree-sitter parser is active for this buffer
        if pcall(vim.treesitter.start, args.buf) then
            vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
            vim.wo[0][0].foldmethod = 'expr'
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    end,
})

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
    callback = function(event)
        local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = event.buf, desc = desc })
        end

        map("gd", vim.lsp.buf.definition, "Go to definition")
        map("<leader>lr", function()
            require("telescope.builtin").lsp_references()
        end, "Find references")
        map("<leader>ln", vim.lsp.buf.rename, "Rename symbol")
        map("<leader>la", vim.lsp.buf.code_action, "Code actions")
        map("<leader>ld", vim.diagnostic.open_float, "Show line diagnostics")
        map("<leader>lf", function()
            vim.lsp.buf.format({ bufnr = event.buf, async = true })
        end, "Format buffer")
    end,
})
