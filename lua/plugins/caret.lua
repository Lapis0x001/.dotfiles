return {
  "gen740/SmoothCursor.nvim",
  config = function()
    require("smoothcursor").setup({
      cursor = "▋",
      texthl = "SmoothCursor",
      linehl = nil,
      fancy = {
        enable = true,
        head = { cursor = "▷", texthl = "SmoothCursor", linehl = nil },
        body = {
          { cursor = "•", texthl = "SmoothCursorRed" },
          { cursor = "•", texthl = "SmoothCursorOrange" },
          { cursor = "•", texthl = "SmoothCursorYellow" },
        },
        tail = { cursor = nil, texthl = "SmoothCursor" },
      },
      speed = 25,
      intervals = 35,
      priority = 10,
    })

    -- =========================
    -- Neovide-only config
    -- =========================
    if vim.g.neovide then
      vim.g.neovide_cursor_animation_length = 0.08
      vim.g.neovide_cursor_trail_size = 0.8
      vim.g.neovide_cursor_antialiasing = true

      vim.g.neovide_cursor_vfx_mode = "torpedo" -- railgun / pixiedust / ripple
      vim.g.neovide_cursor_vfx_particle_lifetime = 1.2
      vim.g.neovide_cursor_vfx_particle_density = 10
      vim.g.neovide_cursor_vfx_particle_speed = 10.0

      vim.g.neovide_scroll_animation_length = 0.15
      vim.g.neovide_transparency = 0.95
      vim.g.neovide_background_color = "#0f1117"

      vim.opt.guicursor = {
        "n-v-c:block",
        "i-ci-ve:ver25",
        "r-cr:hor20",
        "o:hor50",
        "a:blinkwait700-blinkoff400-blinkon250",
      }

      vim.g.neovide_refresh_rate = 144
      vim.g.neovide_confirm_quit = true
    end
  end,
}

