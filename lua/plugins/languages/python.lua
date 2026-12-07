return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- pyright's auto-import index misses stdlib (pathlib, dataclasses, json,
        -- collections) and unopened workspace files; basedpyright indexes them.
        pyright = { enabled = false },
        basedpyright = {
          settings = {
            basedpyright = {
              analysis = {
                autoImportCompletions = true,
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "openFilesOnly",
                -- keep diagnostics close to the old pyright behavior
                typeCheckingMode = "standard",
              },
            },
          },
        },
      },
    },
  },
}
