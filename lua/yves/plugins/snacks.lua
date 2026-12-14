return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  dependencies = { "amansingh-afk/milli.nvim" },
  opts = function()
    local splash = require("milli").load({ splash = "blackhole" })
    return {
      dashboard = {
        enabled = true,
        width = 25,
        preset = {
          header = table.concat(splash.frames[1], "\n"),
          keys = {
            { icon = "", key = "f", desc = "Encontrar arquivo", action = ":Telescope find_files" },
            { icon = "", key = "n", desc = "Novo arquivo", action = ":ene | startinsert" },
            { icon = "", key = "g", desc = "Grep", action = ":lua Snacks.dashboard.pick('live_grep')" },
            { icon = "", key = "r", desc = "Arquivos recentes", action = ":lua Snacks.dashboard.pick('oldfiles')" },
            { icon = "", key = "L", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
            { icon = "", key = "q", desc = "Sair", action = ":qa" },
          },
        },
        formats = {
          key = function(item)
            return { { "[", hl = "special" }, { item.key, hl = "key" }, { "]", hl = "special" } }
          end,
        },
        sections = {
          { section = "header", padding = 1, height = 20 },
          { section = "keys", padding = 2, gap = 0 }
        },
      },
    }
  end,
  config = function(_, opts)
    require("snacks").setup(opts)

    local cor = "#d4d4d4"
    local highlights = {
      "SnacksDashboardHeader",
      "SnacksDashboardIcon",
      "SnacksDashboardDesc",
      "SnacksDashboardKey",
      "SnacksDashboardSpecial",
      "SnacksDashboardFooter",
    }
    for _, hl in ipairs(highlights) do
      vim.api.nvim_set_hl(0, hl, { fg = cor })
    end

    require("milli").snacks({ splash = "blackhole", loop = true })
  end,
}
