return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        delay = 0,
        spec = {
            { "<leader>h",  group = "[H]arpoon" },
            { "<leader>hr", group = "[R]eplace" },
            { "<leader>l",  group = "[L]SP" },
            { "<leader>s",  group = "[S]earch" },
        },
    },
}
