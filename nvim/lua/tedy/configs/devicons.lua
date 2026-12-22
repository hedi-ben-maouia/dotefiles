-- nvim-web-devicons: file type icons
require("nvim-web-devicons").setup({
    color_icons = true,
    default = true, -- fall back to a default icon when no match is found
    strict = true, -- match by exact extension/filename
    override_by_extension = {
        ["log"] = {
            icon = "",
            color = "#81e043",
            name = "Log",
        },
    },
    override_by_filename = {
        [".gitignore"] = {
            icon = "",
            color = "#f1502f",
            name = "Gitignore",
        },
    },
})
