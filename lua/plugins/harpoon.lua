return {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
        local harpoon = require("harpoon")

        harpoon:setup({
            settings = {
                save_on_toggle = true,
                sync_on_ui_close = true,
            },
        })

        local map = vim.keymap.set

        map("n", "<leader>hp", function()
            harpoon:list():prepend()
        end, { desc = "[P]repend" })
        map("n", "<leader>ha", function()
            harpoon:list():add()
        end, { desc = "[A]ppend" })
        map("n", "<leader>hd", function()
            harpoon:list():remove()
        end, { desc = "[D]elete" })
        map("n", "<leader>hl", function()
            harpoon.ui:toggle_quick_menu(harpoon:list())
        end, { desc = "[L]ist" })

        map("n", "<leader>hr1", function()
            harpoon:list():replace_at(1)
        end, { desc = "Slot [1]" })
        map("n", "<leader>hr2", function()
            harpoon:list():replace_at(2)
        end, { desc = "Slot [2]" })
        map("n", "<leader>hr3", function()
            harpoon:list():replace_at(3)
        end, { desc = "Slot [3]" })
        map("n", "<leader>hr4", function()
            harpoon:list():replace_at(4)
        end, { desc = "Slot [4]" })

        map("n", "<A-1>", function()
            harpoon:list():select(1)
        end)
        map("n", "<A-2>", function()
            harpoon:list():select(2)
        end)
        map("n", "<A-3>", function()
            harpoon:list():select(3)
        end)
        map("n", "<A-4>", function()
            harpoon:list():select(4)
        end)
    end,
}
