return {
    {
        "nvim-mini/mini.pairs",
        event = "InsertEnter",
        config = true,
    },
    {
        "kylechui/nvim-surround",
        event = "VeryLazy",
        config = function()
            require("nvim-surround").setup({})
        end,
    },
    {
        "alexghergh/nvim-tmux-navigation",
        config = function()
            local nvim_tmux_nav = require("nvim-tmux-navigation")

            nvim_tmux_nav.setup({
                disable_when_zoomed = true, -- defaults to false
            })

            vim.keymap.set("n", "<C-h>", nvim_tmux_nav.NvimTmuxNavigateLeft)
            vim.keymap.set("n", "<C-j>", nvim_tmux_nav.NvimTmuxNavigateDown)
            vim.keymap.set("n", "<C-k>", nvim_tmux_nav.NvimTmuxNavigateUp)
            vim.keymap.set("n", "<C-l>", nvim_tmux_nav.NvimTmuxNavigateRight)
        end,
    },
    {
        "lambdalisue/suda.vim",
        -- 文件不可读/不可写时自动走 sudo（:e :w 无需手工干预）
        init = function()
            vim.g.suda_smart_edit = 1
            -- :w!! 触发 SudaWrite（仅在整行命令恰好是 w!! 时展开，避免误替换）
            vim.cmd([[cabbrev <expr> w!! getcmdline() ==# 'w!!' ? 'SudaWrite' : 'w!!']])
        end,
        -- 不能用 cmd/keys 懒加载：suda_smart_edit 的 BufEnter autocmd 在 plugin/ 里，
        -- 懒加载会导致 autocmd 永远不注册，自动模式失效
    },
}
