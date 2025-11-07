local dap = require("dap")
local dapui = require("dapui")
local utils = require("dap.utils")

require("overseer").setup()

dap.adapters = {
		["pwa-node"] = {
				type = "server",
				host = "localhost",
				port = "${port}",
				executable = {
						command = "node",
						args = {"/home/baimungi/nvim_plugins/js-debug/src/dapDebugServer.js", "${port}"},
				}
		},

}

for _, language in ipairs({ "typescript", "javascript" }) do
  dap.configurations[language] = {
    {
      type = "pwa-node",
      request = "launch",
      name = "Launch file",
      program = "${file}",
      cwd = "${workspaceFolder}",
    },
    {
      type = "pwa-node",
      request = "attach",
      name = "Attach to process ID",
      processId = utils.pick_process,

	  cwd = "${workspaceFolder}",
    },
    {
      type = "pwa-chrome",
      request = "launch",
      name = "Launch & Debug Chrome",
      url = function()
        local co = coroutine.running()
        return coroutine.create(function()
          vim.ui.input({
            prompt = "Enter URL: ",
            default = "http://localhost:3000",
          }, function(url)
            if url == nil or url == "" then
              return
            else
              coroutine.resume(co, url)
            end
          end)
        end)
      end,
      webRoot = vim.fn.getcwd(),
      protocol = "inspector",
      sourceMaps = true,
      userDataDir = false,
    },
    {
      name = "----- ↓ launch.json configs ↓ -----",
      type = "",
      request = "launch",
    },
  }
end


dapui.setup({
  icons = { expanded = "▾", collapsed = "▸", current_frame = "*" },
  controls = {
    icons = {
      pause = "⏸",
      play = "▶",
      step_into = "⏎",
      step_over = "⏭",
      step_out = "⏮",
      step_back = "b",
      run_last = "▶▶",
      terminate = "⏹",
      disconnect = "⏏",
    },
  },
})

dap.listeners.after.event_initialized["dapui_config"] = dapui.open
dap.listeners.before.event_terminated["dapui_config"] = dapui.close
dap.listeners.before.event_exited["dapui_config"] = dapui.close


local map = function(keys, func, desc)
		if desc then
				desc = "[D]ebugger: " .. desc
		end
		if keys then
				keys = "<leader>d" .. keys
		end
		vim.keymap.set("n", keys, func, { desc = desc })
end

map("B", function()
          dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
  end, "Set [B]reakpoint")
map("b", dap.toggle_breakpoint, "Toggle [B]reakpoint")
map("c", dap.continue, "[C]ontinue")
map("C", function()
		require("dap").run_to_cursor()
		end, "Run to [C]ursor")
map("g", function()
		require("dap").goto_()
		end, "[G]o to line (no execute)")
map("j", dap.down, "Down")
map("k", dap.up, "Up")
map("l", dap.run_last, "Run [L]ast")
map("p", dap.pause, "Pause")


map("r", function()
		dap.repl.toggle()
		end, "Toggle REPL")
map("s", dap.session, "Session")
map("t", dap.terminate, "Terminate")
map("w", function()
		require("dap.ui.widgets").hover()
		end, "Widgets")

map("u", function()
		 dapui.toggle({
		    reset = true,
		 })
		end, "Toggle [U]I")
map("e", function()
		dapui.eval()
		end, "Eval")
