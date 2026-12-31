return {
    {
        "ibhagwan/fzf-lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            file_icon_padding = " ",
            grep = {
                rg_opts = "--column --line-number --no-heading --color=always --smart-case --max-columns=4096 --hidden --glob=!.git -e",
            },
        },
        cmd = "FzfLua",
        keys = {
            {
                "ff",
                function()
                    require("fzf-lua").files()
                end,
                desc = "Fzf: find files",
            },
            {
                "fb",
                function()
                    require("fzf-lua").buffers()
                end,
                desc = "Fzf: find buffers",
            },
            {
                "fr",
                function()
                    require("fzf-lua").lsp_references()
                end,
                desc = "Fzf: lsp references",
            },
            {
                "fc",
                function()
                    require("fzf-lua").git_status()
                end,
                desc = "Fzf: git status",
            },
            {
                "fd",
                function()
                    require("fzf-lua").lsp_document_diagnostics()
                end,
                desc = "Fzf: buffer diagnostics",
            },
            {
                "fg",
                function()
                    local search
                    if vim.fn.mode():match("^[vV\22]") then
                        search = require("fzf-lua.utils").get_visual_selection()
                    end
                    require("fzf-lua").lgrep_curbuf({ search = search })
                end,
                mode = { "n", "x" },
                desc = "Fzf: live grep current buffer (or selection)",
            },
            {
                "fG",
                function()
                    require("fzf-lua").live_grep()
                end,
                desc = "Fzf: live grep cwd",
            },
            {
                "fw",
                function()
                    local search
                    if vim.fn.mode():match("^[vV\22]") then
                        search = require("fzf-lua.utils").get_visual_selection()
                    else
                        search = vim.fn.expand("<cword>")
                    end
                    require("fzf-lua").lgrep_curbuf({ search = search })
                end,
                mode = { "n", "x" },
                desc = "Fzf: search word / selection in current buffer",
            },
            {
                "fs",
                function()
                    require("fzf-lua").lsp_document_symbols()
                end,
                desc = "Fzf: buffer symbols",
            },
        },
    },
}
