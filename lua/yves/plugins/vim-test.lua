local kmp = vim.keymap

return {
  "vim-test/vim-test",
  dependecies = {
    "preservim/vimux"
  },
  kmp.set('n', '<leader>t', ':TestNearest<CR>'),
  kmp.set('n', '<leader>T', ':TestFile<CR>'),
  kmp.set('n', '<leader>a', ':TestSuite<CR>'),
  kmp.set('n', '<leader>l', ':TestLast<CR>'),
  kmp.set('n', '<leader>g', ':TestVisit<CR>'),
  vim.cmd("let test#strategy = 'vimux'")
}
