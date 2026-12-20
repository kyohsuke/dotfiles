return {
  {
    "yutkat/git-rebase-auto-diff.nvim",

    -- git rebase の todo 編集画面でロード
    ft = { "gitrebase" },

    opts = {
      -- diff ウィンドウの高さ（画面の50%）
      size = math.floor(vim.o.lines * 0.5),

      -- git diff を使用
      -- true にすると git show --stat --patch を使用
      run_show = false,
    },
  },
}
