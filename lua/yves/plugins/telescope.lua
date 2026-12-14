return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  config = function()
    require("telescope").setup({
      extensions = {
        fzf = {
          fuzzy = true,
          override_generic_sorter = true,
          override_file_sorter = true,
          case_mode = "smart_case",
        },
      },
      defaults = {
        vimgrep_arguments = {
          "rg",
          "--color=never",
          "--no-heading",
          "--with-filename",
          "--line-number",
          "--column",
          "--smart-case",
          "--glob=!**/.git/*",
          "--glob=!**/build/*",
        },
        file_ignore_patterns = {
          "node_modules",
          "%.git/",
          "build/",
          "dist/",
          "target/",
          "__pycache__/",
          "%.o$",
          "%.vtk$",
        },
      },
      pickers = {
        find_files = {
          find_command = {
            "rg",
            "--hidden",
            "--files",
            "--glob=!**/.git/*",
            "--glob=!**/build/*",
            "--glob=!**/mnt/midia/vídeos/1 Filmes/*",
            "--glob=!**/Nova pasta ([0-9])/*"
          },
        },
      },
    })
    require("telescope").load_extension("fzf")
  end,
}
