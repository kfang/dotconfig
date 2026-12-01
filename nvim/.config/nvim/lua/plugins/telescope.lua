return {
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        "nvim-treesitter/nvim-treesitter",
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    keys = function()
        local builtin = require("telescope.builtin")
        return {
            { "<leader>ff", builtin.find_files, desc = "Find files" },
            { "<leader>fg", builtin.live_grep, desc = "Grep" },
            { "<leader>fr", builtin.lsp_references, desc = "(LSP) Find References" },
            { "<leader>fi", builtin.lsp_incoming_calls, desc = "(LSP) Find Incoming Calls" },
            { "<leader>fo", builtin.lsp_outgoing_calls, desc = "(LSP) Find Outgoing Calls" },
        }
    end,
}
