return {

  -- Markdown
  { "dhruvasagar/vim-table-mode" },
  { "iamcco/markdown-preview.nvim", build = "cd app && npm install" },
  { "davidmh/mdx.nvim", dependencies = { "nvim-treesitter/nvim-treesitter" } },
  { "tigion/nvim-asciidoc-preview", ft = { "asciidoc" }, build = "cd server && npm install --omit=dev" },
  { "antonk52/vim-browserslist" },



















}
