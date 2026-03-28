return {
  "sainnhe/gruvbox-material",
  priority = 1000,
  config = function()
    vim.g.gruvbox_material_background = "hard"
    vim.g.gruvbox_material_foreground = "material"
    vim.g.gruvbox_material_enable_italic = 1
    vim.g.gruvbox_material_dim_inactive_windows = 0
    vim.g.gruvbox_material_better_performance = 1
    vim.g.gruvbox_material_ui_contrast = "high"

    vim.cmd.colorscheme("gruvbox-material")
  end,
}
