-- 1. Diagnostic display
vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
})

-- 2. Auto-enable every server defined in nvim/lsp/*.lua
local lsp_dir = vim.fs.joinpath(vim.fn.stdpath("config"), "lsp")
if vim.uv.fs_stat(lsp_dir) then
  local servers = {}
  for name, kind in vim.fs.dir(lsp_dir) do
    if kind == "file" and name:sub(-4) == ".lua" then
      table.insert(servers, name:sub(1, -5))
    end
  end
  if #servers > 0 then
    vim.lsp.enable(servers)
  end
end

-- 3. Buffer keymaps & native autocomplete on attach
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
  callback = function(args)
    local bufnr = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)

    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
    end

    map("gd", vim.lsp.buf.definition, "Go to definition")
    map("gD", vim.lsp.buf.declaration, "Go to declaration")
    map("gr", vim.lsp.buf.references, "List references")
    map("K", vim.lsp.buf.hover, "Show type & docs")
    map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
    map("<leader>ca", vim.lsp.buf.code_action, "Code action")
    map("<leader>fd", function() vim.lsp.buf.format({ async = true }) end, "Format file")
    map("[d", function() vim.diagnostic.jump({ count = -1 }) end, "Previous error")
    map("]d", function() vim.diagnostic.jump({ count = 1 }) end, "Next error")

    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, bufnr, { autotrigger = false })
      vim.keymap.set("i", "<C-Space>", function() 
	      vim.lsp.completion.get()
	end, { buffer = bufnr, desc = "Trigger LSP completion" })
    end
  end,
})
