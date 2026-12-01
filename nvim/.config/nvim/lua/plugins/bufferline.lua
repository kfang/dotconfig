return {
  'akinsho/bufferline.nvim', 
  dependencies = 'nvim-tree/nvim-web-devicons',
  lazy = false,
  keys = {
      { "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "Prev Buffer" },
      { "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Next Buffer" },
      { "<leader>bd", "<cmd>bd<cr>", desc = "Close Buffer" },
  },
  opts = {
      options = {
          always_show_bufferline = false,
          offsets = {
              {
                  filetype = "neo-tree",
                  text = "Neo-tree",
                  highlight = "Directory",
                  text_align = "left",
              },
          },
      },
  },
  config = function(_, opts)
      require("bufferline").setup(opts)
  end,
}
