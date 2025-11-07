require("nvim-treesitter.configs").setup({
	ensure_installed = {
		"c",
		"cpp",
		"lua",
		"tsx",
		"typescript",
		"javascript",
		"json",
	},
	sync_install = false,
	auto_install = true,
	
	ignore_install = {},
	modules = {},

	highlight = { enable = true },

	textobjects = {
		swap = {
		   enable = true,
		   swap_next = {
			 ["<leader>a"] = "@parameter.inner", 
		   },
		   swap_previous = {
			["<leader>A"] = "@parameter.inner",
		   },
		},
		select = { 
		   enable = true,
		   lookahead = true,
			
		   keymaps = {
			["af"] = "@function.outer",
			["if"] = "@function.inner",
			["ac"] = "@class.outer",
			["ic"] = { query = "@class.inner", desc = "Select inner part of a class region" },
		   },
		},
		move = {
			enable = true,
			set_jumps = true,
		        goto_next_start = {
				["]m"] = "@function.name",
				["]]"] = { query = "@class.outer", desc = "Next class start" },
				["]b"] = "@block.outer",
				["]a"] = "@parameter.inner",
				["]o"] = "@loop.",
				["]s"] = { query = "@local.scope", query_group = "locals", desc = "Next scope" },
				["]z"] = { query = "@fold", query_group = "folds", desc = "Next fold" },
			},
			goto_next_end = {
				["]M"] = "@function.outer",
				["]["] = "@class.outer",
				["]B"] = "@block.outer",
				["]A"] = "@parameter.inner",
			},

			goto_previous_start = {
				["[m"] = "@function.outer",
				["gk"] = "@function.outer",
				["[["] = "@class.outer",
				["[b"] = "@block.outer",
				["[a"] = "@parameter.inner",
			},
			goto_previous_end = {
				["[M"] = "@function.outer",
				["[]"] = "@class.outer",
				["[B"] = "@block.outer",
				["[A"] = "@parameter.inner",
			},
		}
	}
})

require("treesitter-context").setup({
	mode = "topline",
	max_lines = 3,
})

vim.keymap.set("n", "<leader>ut", function()
	local tsc = require("treesitter-context")
	tsc.toggle()
end, {desc = "Toggle treesitter Context"})
