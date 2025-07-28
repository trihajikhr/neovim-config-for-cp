-- daftar repo yang dibutuhkan:

-- /--------------------------------------------
-- repo nvim-dap
-- https://github.com/mfussenegger/nvim-dap

-- repo UI debuggernya
-- https://github.com/rcarriga/nvim-dap-ui

-- repo bantuan untuk nvim-dap-ui
-- https://github.com/nvim-neotest/nvim-nio
-- \--------------------------------------------

return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio", -- WAJIB untuk dap-ui
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      -- Setup dap-ui
      dapui.setup()

      -- Auto open/close dapui
      dap.listeners.before.attach.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.launch.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated.dapui_config = function()
        dapui.close()
      end
      dap.listeners.before.event_exited.dapui_config = function()
        dapui.close()
      end

      -- DAP keymaps
      vim.keymap.set("n", "<leader>dc", function()
        dap.continue()
      end, { desc = "Start/Continue Debugging" })
      vim.keymap.set("n", "<leader>db", function()
        dap.toggle_breakpoint()
      end, { desc = "Toggle Breakpoint" })
      vim.keymap.set("n", "<leader>dB", function()
        vim.ui.input({ prompt = "Breakpoint condition: " }, function(cond)
          if cond then
            dap.set_breakpoint(cond)
          end
        end)
      end, { desc = "Set Conditional Breakpoint" })
      vim.keymap.set("n", "<leader>di", function()
        dap.step_into()
      end, { desc = "Step Into" })
      vim.keymap.set("n", "<leader>do", function()
        dap.step_over()
      end, { desc = "Step Over" })
      vim.keymap.set("n", "<leader>dO", function()
        dap.step_out()
      end, { desc = "Step Out" })
      vim.keymap.set("n", "<leader>dr", function()
        dap.restart()
      end, { desc = "Restart Debug Session" })
      vim.keymap.set("n", "<leader>dx", function()
        dap.terminate()
      end, { desc = "Stop Debug Session" })
      vim.keymap.set("n", "<leader>du", function()
        dapui.toggle()
      end, { desc = "Toggle DAP UI" })

      -- === Keymap untuk debug file yang sedang aktif ===
      vim.keymap.set("n", "<leader>dm", function()
        print("🔨 Compiling with make...")
        local output = vim.fn.system("make")
        if vim.v.shell_error ~= 0 then
          print("❌ Compile error:\n" .. output)
        else
          print("✅ Compile success")
        end
      end, { desc = "Compile (make)" })

      -- === keymap untuk clean program sebelum lagi ===
      vim.keymap.set("n", "<leader>ds", function()
        print("🧹 Clear all build files...")
        local output = vim.fn.system("make clean")
        if vim.v.shell_error ~= 0 then
          print("❌ Cleaning error:\n" .. output)
        else
          print("✅ Cleaning succes")
        end
      end, { desc = "Clean (make clean)" })

      -- === Setup DAP Adapter codelldb ===
      local mason_path = vim.fn.stdpath("data")
      local codelldb_path = mason_path .. "/mason/packages/codelldb/extension/adapter/codelldb"

      dap.adapters.codelldb = {
        type = "server",
        port = "${port}",
        executable = {
          command = codelldb_path,
          args = { "--port", "${port}" },
        },
      }

      -- Konfigurasi untuk C/C++
      local c_config = {
        {
          name = "Launch file",
          type = "codelldb",
          request = "launch",
          program = function()
            return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
        },
        {
          name = "Attach to process",
          type = "codelldb",
          request = "attach",
          pid = require("dap.utils").pick_process,
          cwd = "${workspaceFolder}",
        },
      }

      dap.configurations.c = c_config
      dap.configurations.cpp = c_config
    end,
  },
}
