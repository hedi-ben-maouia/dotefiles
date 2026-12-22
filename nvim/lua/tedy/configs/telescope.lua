-- telescope: fuzzy finder
local telescope = require("telescope")
local actions = require("telescope.actions")
local fb_actions = require("telescope._extensions.file_browser.actions")

telescope.setup({
    defaults = {
        sorting_strategy = "ascending",
        layout_config = {
            horizontal = { prompt_position = "top" },
            vertical = { prompt_position = "top" },
        },
        prompt_prefix = " ",
        -- must be the same display width as entry_prefix below, otherwise the
        -- highlighted row shifts sideways every time you move the cursor
        selection_caret = " ",
        entry_prefix = " ",
        path_display = { "smart" },
        mappings = {
            i = {
                ["<C-k>"] = actions.move_selection_previous,
                ["<C-j>"] = actions.move_selection_next,
                ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
            },
            n = {
                ["q"] = actions.close,
            },
        },
    },
    pickers = {
        find_files = { hidden = true },
    },
    extensions = {
        file_browser = {
            grouped = true,
            hidden = true,
            mappings = {
                i = {
                    -- create / rename / delete / copy / move
                    ["<C-e>"] = fb_actions.create,
                    ["<C-r>"] = fb_actions.rename,
                    ["<C-d>"] = fb_actions.remove,
                    ["<C-y>"] = fb_actions.copy,
                    ["<C-x>"] = fb_actions.move,
                },
            },
        },
    },
})

-- file browser: Telescope UI with create / rename / delete / move
telescope.load_extension("file_browser")
