return {
    {
        "folke/tokyonight.nvim",
        config = function()
            require("tokyonight").setup({
                transparent = true,
                on_colors = function() end,
                on_highlights = function() end,
            })

            vim.cmd("colorscheme tokyonight")
        end,
    },
}
