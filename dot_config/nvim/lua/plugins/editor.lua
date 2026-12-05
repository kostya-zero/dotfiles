return {
    {
        "lewis6991/gitsigns.nvim",
        event = function()
            return { "VeryLazy" }
        end,
    },
    {
        "nvim-neo-tree/neo-tree.nvim",
        ---@module "neo-tree"
        ---@type neotree.Config.Base
        opts = {
            close_if_last_window = true,
            hijeck_netrw_behavior = "open_default",
            window = {
                width = 30,
            },
        },
    },
    {
        "esmuellert/codediff.nvim",
        cmd = "CodeDiff",
        keys = {
            { "<leader>cD", "<cmd>CodeDiff<cr>", desc = "Open CodeDiff" },
        },
        opts = {
            explorer = {
                auto_open_on_cursor = true,
            },
        },
    },
    {
        "folke/snacks.nvim",
        keys = {
            { "<leader>e", false },
            {
                "<leader>E",
                function()
                    Snacks.explorer()
                end,
                desc = "Open Snacks explorer",
            },
            {
                ";;",
                function()
                    Snacks.picker.resume()
                end,
                desc = "Open previous picker",
            },
            {
                "\\\\",
                function()
                    Snacks.picker.buffers()
                end,
                desc = "Show active buffers",
            },
        },
        ---@module "snacks"
        ---@type snacks.Config.base
        opts = {
            scroll = {
                enabled = false,
            },
            picker = {
                sources = {
                    explorer = {
                        layout = {
                            hidden = { "input" },
                            layout = {
                                position = "right",
                                width = 30,
                            },
                        },
                    },
                    files = {
                        layout = {
                            preset = "dropdown",
                        },
                    },
                    buffers = {
                        layout = {
                            preset = "dropdown",
                        },
                    },

                    help = {
                        layout = {
                            preset = "ivy",
                        },
                    },
                    grep = {
                        layout = {
                            preset = "telescope",
                        },
                    },
                },
            },
            dashboard = {
                width = 40,
                sections = {
                    { section = "keys", gap = 0, padding = 1 },
                    { section = "startup" },
                },
            },
            indent = {
                animate = {
                    enabled = false,
                },
                scope = {
                    enabled = false,
                },
            },
        },
    },
}
