-- Locate clangd inside dotfiles/tools/<os>/ first, or fall back to system PATH
local function find_clangd()
  local config_dir = vim.uv.fs_realpath(vim.fn.stdpath("config")) or vim.fn.stdpath("config")
  local dotfiles_dir = vim.fs.dirname(config_dir)
  local sys = vim.uv.os_uname()
  local is_win = sys.sysname:match("Windows") ~= nil

  local platform
  if sys.sysname == "Linux" then
    platform = "linux-x64"
  elseif sys.sysname == "Darwin" then
    platform = (sys.machine == "arm64") and "macos-arm64" or "macos-x64"
  elseif is_win then
    platform = "win-x64"
  end

  if platform then
    local exe = is_win and "clangd.exe" or "clangd"
    local local_bin = vim.fs.joinpath(dotfiles_dir, "tools", platform, exe)
    if vim.uv.fs_stat(local_bin) then
      return local_bin
    end
  end

  return "clangd"
end

return {
  cmd = {
    find_clangd(),
    "--background-index",
    "--clang-tidy",
    "--header-insertion=iwyu",
    "--completion-style=detailed",
  },
  filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
  root_markers = {
    ".clangd",
    "compile_commands.json",
    "compile_flags.txt",
    ".git",
  },
}
