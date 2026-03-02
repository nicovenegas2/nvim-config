return {
	{
		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		build = ":Copilot auth",
		event = "InsertEnter",
		config = function()
			require("copilot").setup({
				suggestion = { enabled = false },
				panel = { enabled = false },
			})
		end,
	},
	{
		"zbirenbaum/copilot-cmp",
		dependencies = {
			"copilot.lua",
			"hrsh7th/nvim-cmp", -- 👈 asegura que cmp esté antes
		},
		config = function()
			local ok, _ = pcall(require, "cmp") -- protección por si aún no cargó
			if ok then
				require("copilot_cmp").setup({
					method = "getCompletionsCycling",
					debounce = 50,
				})
			end
		end,
	},
}
