vim.pack.add({
  'https://github.com/mfussenegger/nvim-dap',
  'https://github.com/nvim-neotest/nvim-nio',
  'https://github.com/rcarriga/nvim-dap-ui',
})

local dap = require("dap")
local codelldb = vim.fn.exepath("codelldb")

if codelldb ~= "" then
  dap.adapters.codelldb = {
    type = "server",
    port = "${port}",
    executable = {
      command = codelldb,
      args = { "--port", "${port}" },
    },
  }

  dap.configurations.c = {
    {
      name = "Launch C program",
      type = "codelldb",
      request = "launch",
      program = function()
        return vim.fn.input(
          "Executable: ",
          vim.fn.getcwd() .. "/main",
          "file"
        )
      end,
      cwd = "${workspaceFolder}",
      args = {},
      runInTerminal = true,
    },
  }

  dap.configurations.cpp = dap.configurations.c

  dap.configurations.rust = {
    {
      name = "Launch Rust executable",
      type = "codelldb",
      request = "launch",
      program = function()
        return vim.fn.input(
          "Executable: ",
          vim.fn.getcwd() .. "/target/debug/",
          "file"
        )
      end,
      cwd = "${workspaceFolder}",
      args = {},
      runInTerminal = true,
    },
  }
else
  vim.notify(
    "CodeLLDB not found; C/C++/Rust debugging is unavailable on this machine.",
    vim.log.levels.WARN
  )
end


local dapui = require("dapui")
dapui.setup()

dap.listeners.before.attach.dapui_config = function() dapui.open() end
dap.listeners.before.launch.dapui_config = function() dapui.open() end
dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
dap.listeners.before.event_exited.dapui_config = function() dapui.close() end
