return {
  "neovim/nvim-lspconfig",
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },
    "mason-org/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
  },
  config = function()
    -- servers
    local servers = {
      bashls = {},
      clangd = {
        cmd = { "clangd", "--background-index", "--clang-tidy", "--compile-commands-dir=build" },
      },
      cssls = {},
      eslint = {},
      html = {},
      jsonls = {},
      lua_ls = {},
      pyright = {},
      ruff = {},
      tailwindcss = {},
      taplo = {},
      ts_ls = {},
      yamlls = {},
    }

    -- formatters
    local formatters = { "clang-format", "prettier", "shellcheck", "shfmt", "stylua" }

    -- install
    local tools = vim.tbl_keys(servers)
    vim.list_extend(tools, formatters)
    require("mason-tool-installer").setup({ ensure_installed = tools })

    -- configure
    for name, cfg in pairs(servers) do
      vim.lsp.config(name, cfg)
    end

    -- enable
    require("mason-lspconfig").setup({ automatic_enable = false })
    vim.lsp.enable(vim.list_extend(vim.tbl_keys(servers), { "rust_analyzer" }))

    -- diagnostics
    vim.diagnostic.config({
      severity_sort = true,
      float = { source = "if_many" },
      underline = { severity = vim.diagnostic.severity.ERROR },
      virtual_text = { spacing = 2, source = "if_many", prefix = "●" },
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = "󰅚 ",
          [vim.diagnostic.severity.WARN] = "󰀪 ",
          [vim.diagnostic.severity.INFO] = "󰋽 ",
          [vim.diagnostic.severity.HINT] = "󰌶 ",
        },
      },
    })

    -- keymaps
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and client.name == "ruff" then
          client.server_capabilities.hoverProvider = false
        end
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = args.buf, desc = "Go to definition" })
        vim.keymap.set({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, { buffer = args.buf, desc = "Code action" })
        vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { buffer = args.buf, desc = "Rename" })
      end,
    })
  end,
}
