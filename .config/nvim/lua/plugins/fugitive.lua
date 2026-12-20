return {
  {
    "tpope/vim-fugitive",

    -- コマンド実行時に遅延ロード
    cmd = {
      "Git",
      "G",

      -- Search / Log
      "Ggrep",
      "Glgrep",
      "Glog",
      "Gclog",
      "Gllog",

      -- Diff
      "Gdiffsplit",
      "Gvdiffsplit",
      "Ghdiffsplit",

      -- File operations
      "Gread",
      "Gwrite",
      "Gwq",
      "Gedit",
      "Gsplit",
      "Gvsplit",

      -- Other
      "GMove",
      "GRename",
      "GDelete",
      "GRemove",
      "GBrowse",
    },
  },
}
