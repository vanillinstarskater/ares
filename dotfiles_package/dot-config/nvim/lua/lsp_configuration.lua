-- lua_ls needs extra configuration to work with embedded lua, like Neovim's config
vim.lsp.config("lua_ls", {
	on_init = function(client)
		client.server_capabilities.documentFormattingProvider = false

		if client.workspace_folders then
			local path = client.workspace_folders[1].name
			if
				path ~= vim.fn.stdpath("config")
				and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
			then
				return
			end
		end
		local current_settings = client.config.settings --[[@as lspconfig.settings.lua_ls]]
		client.config.settings.Lua = vim.tbl_deep_extend("force", current_settings.Lua, {
			runtime = {
				version = "LuaJIT",
				path = { "lua/?.lua", "lua/?/init.lua" },
			},
			workspace = {
				checkThirdParty = false,
				library = vim.api.nvim_get_runtime_file("", true),
			},
		})
	end,
	---@type lspconfig.settings.lua_ls
	settings = {
		Lua = {
			format = { enable = false },
		},
	},
})

-- Override nil_ls, since I use alejandra for formatting nix instead
vim.lsp.config("nil_ls", {
	on_init = function(client)
		client.server_capabilities.documentFormattingProvider = false
	end,
})

-- This diagnostic is useless, and it's incredibly annoying to work on platform-specific code for another OS with it graying out and underlining everything I'm working on
vim.lsp.config("rust_analyzer", {
	settings = {
		["rust-analyzer"] = {
			diagnostics = {
				disabled = { "inactive_code" },
			},
		},
	},
})
