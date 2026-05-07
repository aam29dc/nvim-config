return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      ----------------------------------------------------
      -- UI SETUP (auto layout)
      ----------------------------------------------------
      dapui.setup({
        layouts = {
          {
            elements = {
              { id = "scopes", size = 0.35 },
              { id = "breakpoints", size = 0.15 },
              { id = "stacks", size = 0.25 },
              { id = "watches", size = 0.25 },
            },
            size = 40,
            position = "left",
          },
          {
            elements = {
              { id = "repl", size = 0.5 },
              { id = "console", size = 0.5 },
            },
            size = 0.25,
            position = "bottom",
          },
        },
      })

      ----------------------------------------------------
      -- AUTO OPEN / CLOSE UI
      ----------------------------------------------------
      dap.listeners.after.event_initialized["dapui"] = function()
        dapui.open()
      end

      dap.listeners.before.event_terminated["dapui"] = function()
        dapui.close()
      end

      dap.listeners.before.event_exited["dapui"] = function()
        dapui.close()
      end

      ----------------------------------------------------
      -- C++ DEBUGGER (codelldb - stable)
      ----------------------------------------------------
      dap.adapters.codelldb = {
        type = "server",
        port = "${port}",
        executable = {
          command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
          args = { "--port", "${port}" },
        },
      }

      dap.configurations.cpp = {
        {
          name = "Launch program",
          type = "codelldb",
          request = "launch",
          program = function()
            return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/app")
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
        },
      }

      dap.configurations.c = dap.configurations.cpp

      ----------------------------------------------------
      -- KEYBINDS (no conflicts)
      ----------------------------------------------------
      vim.keymap.set("n", "<F5>", function()
        dap.continue()
      end)

      vim.keymap.set("n", "<F9>", function()
        dap.toggle_breakpoint()
      end)

      vim.keymap.set("n", "<F10>", function()
        dap.step_over()
      end)

      vim.keymap.set("n", "<F11>", function()
        dap.step_into()
      end)

      vim.keymap.set("n", "<F12>", function()
        dap.step_out()
      end)

      vim.keymap.set("n", "<F8>", function()
        dapui.toggle()
      end)
    end,
  },
}
