return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        -- your configuration comes here
        -- or leave it empty to use the default settings
        -- refer to the configuration section below
    },
    keys = {
        {
            "<leader>?",
            function()
                require("which-key").show({ global = false })
            end,
            desc = "Buffer Local Keymaps (which-key)",
        },
        { "<leader>ca", vim.lsp.buf.code_action,   desc = "Code action" },
        { "<leader>cr", vim.lsp.buf.rename,        desc = "Rename symbol" },
        { "<leader>ee", vim.diagnostic.open_float, desc = "Show diagnostic" },
        { "<leader>en", vim.diagnostic.goto_next,  desc = "Next diagnostic" },
        { "<leader>ep", vim.diagnostic.goto_prev,  desc = "Previous diagnostic" },
    }
}
