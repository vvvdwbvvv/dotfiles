return {
  { "nvim-tree/nvim-web-devicons" },
  { "nvim-lualine/lualine.nvim" },
  { "akinsho/bufferline.nvim" },
  { "clearaspect/onehalf" },
  { "Khaledgarbaya/night-owl-vim-theme" },
  { "bluz71/vim-nightfly-colors" },
  { "maxmx03/FluoroMachine.nvim" },
  { "rose-pine/neovim", name = "rose-pine" },
  { "EdenEast/nightfox.nvim" },
  { "scajanus/jbeans" },
  {
    "adibhanna/yukinord.nvim",
    priority = 1000,
    config = function()
      require("yukinord").setup({
        style = "dark",
        transparent = false,
        transparent_sidebar = false,
      })
      vim.cmd.colorscheme("yukinord")
    end,
  },
}
