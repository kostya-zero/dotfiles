return {
    {
        "oxidescheme/nvim",
        name = "oxide",
        lazy = true,
        ---@module "oxide"
        opts = {
            transparent = false,
            on_highlights = function(highlights, colors)
                highlights.SnacksIndent = { fg = "#383838" }
                return highlights
            end,
        },
    },
}
