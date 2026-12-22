-- if true then return {
--     -- {
--     --     "nvim-treesitter/nvim-treesitter",
--     --     branch = "main",
--     --     build = ":TSUpdate",
--     -- },
-- } end
return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    dependencies = {
        {"nvim-treesitter/nvim-treesitter-textobjects", branch="main"},
    },
    config = function()
        -- The main branch ignores `highlight = { enable = true }`, so start it ourselves.
        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true }),
            callback = function(args)
                -- keep regex syntax if the parser or its highlight query is missing or broken
                local lang = vim.treesitter.language.get_lang(args.match) or args.match
                local ok, query = pcall(vim.treesitter.query.get, lang, "highlights")
                if ok and query then
                    pcall(vim.treesitter.start, args.buf, lang)
                end
            end,
        })

        ---@diagnostic disable-next-line: missing-fields
        require("nvim-treesitter").setup {
            ensure_installed = { "lua", "python", "markdown", "yaml", "toml", "xml", "ini", "csv", "comment", "sql", },
            auto_install = true,
            highlight = { enable = true },
            injections = {
                enable = true
            },
            incremental_selection = {
                enable = true,
                keymaps = {
                    init_selection = "<C-space>",
                    node_incremental = "<C-space>",
                    scope_incremental = false,
                    node_decremental = "<bs>",
                },
            },
            rainbow = {
                enable = true,
                disable = { "html" },
                extended_mode = false,
                max_file_lines = nil,
            },
            sync_install = false,
            ignore_install = {},
            textobjects = {
                select = {
                    enable = true,
                    lookahead = true,
                    keymaps = {
                        ["af"] = "@function.outer",
                        ["if"] = "@function.inner",
                        ["ac"] = "@class.outer",
                        ["ic"] = "@class.inner",
                        ["al"] = "@loop.outer",
                        ["il"] = "@loop.inner",
                        ["aa"] = "@parameter.outer",
                        ["ia"] = "@parameter.inner",
                        ["as"] = "@statement.outer",
                        ["is"] = "@statement.inner",
                    },
                },
            },
        }
    end,
}
