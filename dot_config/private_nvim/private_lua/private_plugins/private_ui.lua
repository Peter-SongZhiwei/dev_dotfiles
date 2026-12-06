return {
    -- upper bufferline
    {
        "akinsho/bufferline.nvim",
        after = "catppuccin",
        config = function()
            require("bufferline").setup({
                highlights = require("catppuccin.special.bufferline").get_theme(),
            })
        end,
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },
    -- bracket / indent scope guide lines
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            indent = { char = "│" },
            scope = { enabled = true, show_start = false, show_end = false },
        },
    },
    -- rainbow brackets: different color per nesting level (catppuccin mocha).
    -- config.rainbow also works around upstream's recursive match-tree walk,
    -- which overflowed the Lua stack when fff closed its picker windows.
    {
        "HiPhish/rainbow-delimiters.nvim",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("config.rainbow").setup()
        end,
    },
    -- under status line
    {
        "nvim-lualine/lualine.nvim",
        opts = {
            options = {
                -- catppuccin.nvim ships the lualine theme as "catppuccin-nvim"
                -- (flavour-aware); plain "catppuccin" does not exist.
                theme = "catppuccin-nvim",
                globalstatus = true,
            },
            sections = {
                lualine_a = { "mode" },
                lualine_b = { "diff", "diagnostics" },
                lualine_c = {
                    -- Path of the current buffer relative to the working directory,
                    -- so it stays meaningful without showing the absolute home path.
                    { "filename", path = 1, symbols = { modified = " ●", unnamed = "[No Name]" } },
                    "%S", -- showcmd: pending command stays in the statusline (cmdheight = 0)
                },
                lualine_x = { "encoding", "fileformat", "filetype" },
                lualine_y = { "progress" },
                lualine_z = { "branch" },
            },
        },
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },
}
