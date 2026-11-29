-- Trying markview.nvim in place of render-markdown.nvim (from the lang.markdown extra).
return {
  { "MeanderingProgrammer/render-markdown.nvim", enabled = false },
  {
    "OXY2DEV/markview.nvim",
    lazy = false, -- the plugin lazy-loads itself; lazy-loading it breaks previews
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
      preview = {
        modes = { "n", "no", "c", "i" }, -- render in insert mode too
        hybrid_modes = { "i" }, -- ...but show raw text around the cursor while typing
        linewise_hybrid_mode = true, -- raw = cursor line only, not the whole block
      },
    },
    keys = {
      { "<leader>um", "<cmd>Markview toggle<cr>", desc = "Toggle Markview (buffer)" },
      { "<leader>uM", "<cmd>Markview splitToggle<cr>", desc = "Toggle Markview splitview" },
      { "<leader>uH", "<cmd>Markview HybridToggle<cr>", desc = "Toggle Markview hybrid mode" },
    },
  },
}
