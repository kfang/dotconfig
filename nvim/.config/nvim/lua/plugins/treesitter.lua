return {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    branch = "main",
    build = ':TSUpdate',
    config = function()
        local ts = require("nvim-treesitter")

        local languages = {
            "bash",
            "c",
            "css",
            "go",
            "html",
            "javascript",
            "json",
            "lua",
            "markdown",
            "markdown_inline",
            "python",
            "query",
            "rust",
            "typescript",
            "vim",
            "vimdoc",
            "yaml",
        }

        ts.setup({})
        ts.install(languages)
    end,
}
