-- rainbow-delimiters.nvim setup with two local guards against its match-tree
-- walk. Both are workarounds for problems seen when a plugin closes a window
-- while delimiters are still attached (the picker from dmtrKovalenko/fff was
-- the reported victim).
local M = {}

-- Catppuccin Mocha colours, one per nesting level.
local HIGHLIGHT_GROUPS = {
    RainbowDelimiterRed = "#f38ba8",
    RainbowDelimiterYellow = "#f9e2af",
    RainbowDelimiterBlue = "#89b4fa",
    RainbowDelimiterOrange = "#fab387",
    RainbowDelimiterGreen = "#a6e3a1",
    RainbowDelimiterViolet = "#cba6f7",
    RainbowDelimiterCyan = "#89dceb",
}

local function define_highlight_groups()
    for name, fg in pairs(HIGHLIGHT_GROUPS) do
        vim.api.nvim_set_hl(0, name, { fg = fg })
    end
end

---Upstream walks its match tree recursively; with this Neovim a tree deeper
---than roughly seven thousand levels overflows the Lua stack, and the error
---surfaces inside `vim.hl.range` (see `:messages` prints a traceback of
---repeated `match-tree.lua` frames). Replacing the walk with an explicit stack
---keeps the recursion depth constant, so a pathological tree only costs time.
local function highlight_iteratively()
    local ok, match_tree = pcall(require, "rainbow-delimiters.match-tree")
    if not ok or type(match_tree.highlight) ~= "function" then
        return
    end

    function match_tree.highlight(tree, bufnr, lang, level, pred)
        local lib = require("rainbow-delimiters.lib")
        local pending = { { node = tree, level = level } }

        while #pending > 0 do
            local item = table.remove(pending)
            local node = item.node

            if not (pred and not pred(node)) then
                local hlgroup = lib.hlgroup_at(item.level)
                for delimiter in node.match.delimiters:items() do
                    lib.highlight(bufnr, lang, delimiter, hlgroup)
                end
                for child in node.children:items() do
                    pending[#pending + 1] = { node = child, level = item.level + 1 }
                end
            end
        end
    end
end

---fff sets the previewed file's filetype on a `nofile` scratch buffer, so
---rainbow-delimiters would attach there and parse a truncated preview slice.
---The highlighting is wasted work and the buffer is wiped when the picker
---closes. Only real file buffers need delimiter colours.
local function is_file_buffer(bufnr)
    return vim.bo[bufnr].buftype == ""
end

function M.setup()
    define_highlight_groups()
    highlight_iteratively()
    require("rainbow-delimiters.setup").setup({ condition = is_file_buffer })
end

return M
