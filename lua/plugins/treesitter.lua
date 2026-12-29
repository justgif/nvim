return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    lazy = false,
    config = function()
        local ts = require("nvim-treesitter")

        local function attach(buf, lang)
            if not vim.treesitter.language.add(lang) then
                return
            end

            local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(buf))
            local max_filesize = 100 * 1024
            if ok and stats and stats.size > max_filesize then
                vim.notify(
                    "File larger than 100KB. Treesitter disabled for performance.",
                    vim.log.levels.WARN,
                    { title = "Treesitter" }
                )
            else
                vim.treesitter.start(buf, lang)
            end

            if vim.treesitter.query.get(lang, "indents") then
                vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end
        end

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("treesitter-setup", { clear = true }),
            callback = function(args)
                local lang = vim.treesitter.language.get_lang(args.match)
                if not lang then
                    return
                end

                local buf = args.buf
                if not vim.list_contains(ts.get_installed(), lang) and vim.list_contains(ts.get_available(), lang) then
                    ts.install(lang):await(vim.schedule_wrap(function()
                        if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].filetype == args.match then
                            attach(buf, lang)
                        end
                    end))
                else
                    attach(buf, lang)
                end
            end,
        })
    end,
}
