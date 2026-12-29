local M = {}

local dependencies = {
    ["curl"] = "curl",
    ["fd"] = "fd",
    ["gcc"] = "gcc",
    ["git"] = "git",
    ["gzip"] = "gzip",
    ["make"] = "make",
    ["node"] = "nodejs",
    ["npm"] = "npm",
    ["python3"] = "python",
    ["rg"] = "ripgrep",
    ["tar"] = "tar",
    ["tree-sitter"] = "tree-sitter-cli",
    ["unzip"] = "unzip",
}

function M.setup()
    if not vim.uv.fs_stat("/etc/arch-release") or #vim.api.nvim_list_uis() == 0 then
        return
    end

    local missing = {}

    for executable, package in pairs(dependencies) do
        if vim.fn.executable(executable) == 0 then
            table.insert(missing, package)
        end
    end

    if #missing == 0 then
        return
    end

    table.sort(missing)

    local prompt = "Missing Arch dependencies:\n\n" .. table.concat(missing, "\n") .. "\n\nInstall now?"

    if vim.fn.confirm(prompt, "&Yes\n&No", 2) ~= 1 then
        return
    end

    vim.cmd("botright new")

    vim.fn.jobstart({ "sudo", "pacman", "-S", "--needed", unpack(missing) }, {
        term = true,
        on_exit = vim.schedule_wrap(function(_, code)
            if code == 0 then
                vim.fn.confirm("Dependencies installed. Restart Neovim.", "&OK", 1, "Info")
            else
                vim.fn.confirm("Dependency installation failed.", "&OK", 1, "Error")
            end
        end),
    })

    vim.cmd("startinsert")
    return true
end

return M
