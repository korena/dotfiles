-- set configuration for python-lsp-server
-- for this to work, you need:
-- pip install python-lsp-server pylint pycodestyle pyflakes pydocstyle rope
--@type vim.lsp.Config
return {
  filetypes = { "python" },              -- file types to attach to
  cmd = { "python", "-m", "pylsp" },
  on_new_config = function(new_config, root_dir)
  -- root_dir here is the auto‑detected project root (or nil)
  if root_dir then
    local venv = vim.fs.joinpath(root_dir, ".venv")
    if vim.fn.isdirectory(venv) == 1 then
      new_config.cmd_env = new_config.cmd_env or {}
      new_config.cmd_env.VIRTUAL_ENV = venv
      -- Optionally, also set PYTHONPATH to the site‑packages if needed
      -- But VIRTUAL_ENV alone often works.
    end
  end
  end,
  settings = {
    pylsp = {
      plugins = {
        pylint = { enabled = true },
        pycodestyle = { maxLineLength = 120 },
      },
    },
  },

}
