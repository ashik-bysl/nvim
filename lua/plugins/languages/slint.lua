-- Slint UI files (.slint). The Rust side is covered by rust.lua.
-- slint-lsp also formats, which Conform reaches through its LSP fallback.

local function preview()
  local client = vim.lsp.get_clients({ bufnr = 0, name = "slint_lsp" })[1]
  if not client then
    vim.notify("slint-lsp is not attached", vim.log.levels.WARN)
    return
  end
  -- An empty component name previews the last exported component in the file.
  client:exec_cmd({
    title = "Show Preview",
    command = "slint/showPreview",
    arguments = { vim.uri_from_bufnr(0), "" },
  }, { bufnr = 0 })
end

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "slint" } },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- LazyVim installs this through Mason.
        slint_lsp = {
          keys = {
            { "<leader>cp", preview, desc = "Slint Preview" },
          },
        },
      },
    },
  },
}
