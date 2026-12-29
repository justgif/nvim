return {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        {
            "nvim-telescope/telescope-fzf-native.nvim",
            build = "make",
            -- Determine whether this plugin should be loaded
            -- NOTE: Requires make to be installed
            cond = function()
                return vim.fn.executable("make") == 1
            end,
        },
        "nvim-telescope/telescope-ui-select.nvim",
        "debugloop/telescope-undo.nvim",
        {
            "nvim-tree/nvim-web-devicons",
            enabled = vim.g.have_nerd_font,
        },
    },
    config = function()
        require("telescope").setup({
            extensions = {
                ["ui-select"] = {
                    require("telescope.themes").get_dropdown(),
                },
                undo = {},
            },
        })

        pcall(require("telescope").load_extension, "fzf")
        pcall(require("telescope").load_extension, "ui-select")
        pcall(require("telescope").load_extension, "undo")

        local map = vim.keymap.set
        local builtin = require("telescope.builtin")

        map("n", "<leader><leader>", builtin.find_files, { desc = "Find Files" })
        map("n", "<leader>b", builtin.buffers, { desc = "[B]uffers" })
        map("n", "<leader>sb", builtin.builtin, { desc = "[B]uiltin" })
        map("n", "<leader>sd", builtin.diagnostics, { desc = "[D]iagnostics" })
        map("n", "<leader>sg", builtin.live_grep, { desc = "[G]rep" })
        map("n", "<leader>sh", builtin.help_tags, { desc = "[H]elp" })
        map("n", "<leader>sk", builtin.keymaps, { desc = "[K]eymaps" })
        map("n", "<leader>u", ":Telescope undo<CR>", { desc = "[U]ndo History" })

        map("n", "<leader>sf", function()
            builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
                winblend = 10,
                previewer = false,
            }))
        end, { desc = "Current [F]ile" })

        map("n", "<leader>sn", function()
            builtin.find_files({ cwd = vim.fn.stdpath("config") })
        end, { desc = "[N]eovim Files" })
    end,
}
