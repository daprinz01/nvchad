require("nvchad.configs.lspconfig").defaults()
-- OmniSharp customization
vim.lsp.config("omnisharp", {
  cmd = {
    "OmniSharp",
    "--languageserver",
    "--hostPID",
    tostring(vim.fn.getpid()),
    "--dotnet",
    "/usr/local/bin/dotnet8",
  },

  enable_editorconfig_support = true,
  enable_ms_build_load_projects_on_demand = true,
  enable_roslyn_analyzers = true,
  organize_imports_on_format = false,
})

local servers = { "html", "cssls", "omnisharp", "gopls" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
