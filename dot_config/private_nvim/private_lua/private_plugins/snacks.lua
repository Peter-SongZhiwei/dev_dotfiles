return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        dashboard = {
            enabled = true,
            preset = {
                pick = function(cmd, opts)
                    if cmd == "files" and not (opts and opts.cwd) then
                        return require("fff").find_files()
                    elseif cmd == "live_grep" then
                        return require("fff").live_grep()
                    end
                    return Snacks.picker(cmd, opts)
                end,
            },
            sections = {
                { section = "header" },
                { section = "keys", gap = 1, padding = 1 },
                {
                    icon = " ",
                    key = "G",
                    desc = "Git Status",
                    action = ":lua Snacks.picker.git_status()",
                    enabled = function() return Snacks.git.get_root(vim.fn.getcwd()) ~= nil end,
                    padding = 1,
                },
                { section = "startup" },
            },
        },
        picker = { enabled = true, ui_select = false },
    },
    keys = {
        { "<leader>h", function() Snacks.dashboard() end, desc = "Dashboard" },
        { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Git status" },
        { "<leader>gd", function() Snacks.picker.git_diff() end, desc = "Git diff" },
        { "<leader>gl", function() Snacks.picker.git_log() end, desc = "Git log" },
        { "<leader>gb", function() Snacks.picker.git_branches() end, desc = "Git branches" },
        { "<leader>gB", function() Snacks.git.blame_line() end, desc = "Git blame line" },
        { "<leader>go", function() Snacks.gitbrowse() end, mode = { "n", "x" }, desc = "Git browse" },
        {
            "<leader>gg",
            function() Snacks.terminal("gitui", { cwd = Snacks.git.get_root() }) end,
            desc = "GitUI",
        },
    },
}
