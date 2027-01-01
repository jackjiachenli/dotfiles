return {
  "vague-theme/vague.nvim",
  priority = 1000,
  opts = {
    transparent = true,
  },
  config = function(_, opts)
    require("vague").setup(opts)
    vim.cmd.colorscheme("vague")
  end,
}
