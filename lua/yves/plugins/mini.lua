return {
    {
    "nvim-mini/mini.nvim",
    version = false,
    config = function()
      require("mini.pairs").setup()
      require("mini.surround").setup()
      require("mini.comment").setup()
      require("mini.completion").setup()
      require("mini.icons").setup()
      require("mini.animate").setup()
   end,
  },
}
