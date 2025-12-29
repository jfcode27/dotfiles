return {
  {
    "olimorris/onedarkpro.nvim",
    priority = 1000,
    config = function()
      require("onedarkpro").setup({
        options = {
          transparent = true,
          terminal_colors = true,
        },
      })

      vim.cmd("colorscheme onedark_vivid")

      -- Asegurar que el fondo use el de la terminal
      vim.opt.termguicolors = true
      local hl = vim.api.nvim_set_hl
      hl(0, "Normal", { bg = "NONE" })
      hl(0, "NormalNC", { bg = "NONE" })
      hl(0, "NormalFloat", { bg = "NONE" })
      hl(0, "FloatBorder", { bg = "NONE" })
      hl(0, "SignColumn", { bg = "NONE" })
      hl(0, "EndOfBuffer", { bg = "NONE" })
      hl(0, "LineNr", { bg = "NONE" })
      hl(0, "LineNrAbove", { bg = "NONE" })
      hl(0, "LineNrBelow", { bg = "NONE" })
      
      -- Color amarillo para la línea del cursor (más sutil y acorde a OneDark Pro)
      hl(0, "CursorLine", { bg = "#3a3a2a" })
      hl(0, "CursorLineNr", { fg = "#e5c07b", bg = "NONE", bold = true })
      
      -- Fondo transparente para Neo-tree siempre
      hl(0, "NeoTreeNormal", { bg = "NONE" })
      hl(0, "NeoTreeNormalNC", { bg = "NONE" })
    end,
  },
}
