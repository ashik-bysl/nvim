-- Local plugin (lua/mdpreview): live Markdown preview in the browser through pandoc.
return {
  {
    -- Virtual: the code already lives on the runtimepath (this config's lua/mdpreview).
    -- Do not use `dir = stdpath("config")`: lazy.nvim merges specs that share a `dir`.
    "mdpreview.nvim",
    virtual = true,
    main = "mdpreview",
    ft = { "markdown" },
    cmd = { "MarkdownPreview", "MarkdownPreviewStop", "MarkdownPreviewToggle" },
    keys = {
      {
        "<leader>mp",
        function()
          require("mdpreview").toggle()
        end,
        ft = "markdown",
        desc = "Markdown Preview Toggle",
      },
      {
        "<leader>ms",
        function()
          require("mdpreview").stop()
        end,
        ft = "markdown",
        desc = "Markdown Preview Stop",
      },
    },
    opts = {
      port = 0,
      debounce_ms = 200,
      poll_ms = 500,
      open_browser = true,
    },
  },
}
