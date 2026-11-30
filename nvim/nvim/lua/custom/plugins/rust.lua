-- Prefer Mason's extension path so codelldb is started with liblldb.
-- rustaceanvim's default detection uses the Mason PATH shim, which omits that library.
local function mason_codelldb_adapter()
  local ok, registry = pcall(require, 'mason-registry')
  if not ok or not registry.is_installed 'codelldb' then
    return nil
  end

  local pkg = registry.get_package 'codelldb'
  local version_ok, mason_version = pcall(require, 'mason.version')
  local extension
  if version_ok and mason_version.MAJOR_VERSION > 1 then
    extension = vim.fs.joinpath(vim.fn.expand '$MASON', 'packages', pkg.name, 'extension')
  else
    extension = vim.fs.joinpath(pkg:get_install_path(), 'extension')
  end

  local codelldb_path = vim.fs.joinpath(extension, 'adapter', 'codelldb')
  local liblldb_path = vim.fs.joinpath(extension, 'lldb', 'lib', 'liblldb')
  local sysname = vim.uv.os_uname().sysname
  if sysname == 'Windows_NT' then
    codelldb_path = codelldb_path .. '.exe'
    liblldb_path = vim.fs.joinpath(extension, 'lldb', 'bin', 'liblldb.dll')
  else
    liblldb_path = liblldb_path .. (sysname == 'Darwin' and '.dylib' or '.so')
  end

  return require('rustaceanvim.config').get_codelldb_adapter(codelldb_path, liblldb_path)
end

return {
  {
    'mrcjkb/rustaceanvim',
    version = '^6',
    lazy = false,
    init = function()
      vim.g.rustaceanvim = {
        dap = {
          adapter = function()
            local adapter = mason_codelldb_adapter()
            if adapter then
              return adapter
            end

            local command = (vim.fn.executable 'lldb-dap' == 1 and 'lldb-dap') or (vim.fn.executable 'lldb-vscode' == 1 and 'lldb-vscode')
            if not command then
              return false
            end

            return {
              type = 'executable',
              command = command,
              name = 'lldb',
            }
          end,
        },
        server = {
          settings = {
            ['rust-analyzer'] = {
              checkOnSave = true,
              check = {
                command = 'clippy',
              },
              cargo = {
                allFeatures = true,
              },
              procMacro = {
                enable = true,
              },
              assist = {
                importGranularity = 'module',
              },
            },
          },
        },
      }
    end,
  },
}
