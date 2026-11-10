return {
  { "nvim-tree/nvim-web-devicons" },
  {
    "hedyhli/outline.nvim",
    cmd = { "Outline", "OutlineOpen" },
    keys = { { "<leader>o", "<cmd>Outline<CR>", desc = "Toggle outline" } },
    opts = {},
  },
  { "nvim-lualine/lualine.nvim" },
  { "akinsho/bufferline.nvim" },
  { "clearaspect/onehalf" },
  { "Khaledgarbaya/night-owl-vim-theme" },
  { "bluz71/vim-nightfly-colors" },
  { "maxmx03/FluoroMachine.nvim" },
  { "rose-pine/neovim", name = "rose-pine" },
  { "EdenEast/nightfox.nvim" },
  { "scajanus/jbeans" },
  { "adibhanna/yukinord.nvim" },
  {
    "AlexvZyl/nordic.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("nordic")
    end,
  }
}
