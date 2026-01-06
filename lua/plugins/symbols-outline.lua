-- ~/.config/nvim/lua/custom/plugins/symbols-outline.lua
return {
  "simrat39/symbols-outline.nvim",
  cmd = "SymbolsOutline",
  config = function()
    require("symbols-outline").setup({
      auto_close = true,
      show_numbers = false,
      show_relative_numbers = false,
      show_symbol_details = true,
      highlight_hovered_item = true,
      show_guides = true,
    })
  end,
}
