-- These have to come first
do
	vim.loader.enable()
	vim.g.mapleader = " "
	vim.g.maplocalleader = " "
	vim.g.have_nerd_font = true
end

-- Putting plugins in another file, because that's a mess
require("plugins")

-- And lua_ls needs extra configuration to work with embedded lua, like Neovim's config
require("lua_ls_config")

-- Configure things when an LSP server connects
do
	vim.api.nvim_create_autocmd("LspAttach", {
		group = vim.api.nvim_create_augroup("kickstart-lsp-attach", { clear = true }),
		callback = function(event)
			local map = function(keys, func, desc, mode)
				mode = mode or "n"
				vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
			end

			map("grn", vim.lsp.buf.rename, "[R]e[n]ame")
			map("gra", vim.lsp.buf.code_action, "[G]oto Code [A]ction", { "n", "x" })
			map("grD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
			map("<leader>th", function()
				vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
			end, "[T]oggle Inlay [H]ints")
		end,
	})
end

-- Simple plugin-less folding
do
	vim.o.foldenable = true
	vim.o.foldlevel = 99
	vim.o.foldmethod = "expr"
	vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
	vim.o.foldtext = ""
	vim.opt.foldcolumn = "0"
	vim.opt.fillchars:append({ fold = " " })
end

-- Fix tabs
do
	vim.o.tabstop = 2
	vim.o.expandtab = true
end

-- Fix splits
do
	vim.o.splitright = true
	vim.o.splitbelow = true
	vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
	vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
	vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
	vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })
end

-- Quick navigation
do
	vim.o.number = true
	vim.o.relativenumber = true
	vim.o.cursorline = true
	vim.o.cursorcolumn = true
end

-- Style
do
	vim.o.list = true
	vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
	vim.o.showmode = false
	vim.o.termguicolors = true
	vim.o.breakindent = true
	vim.o.signcolumn = "yes"
end

-- Etc
do
	vim.o.clipboard = "unnamedplus"

	vim.keymap.set("n", "<esc>", "<cmd>noh<LF>")

	vim.o.spell = true
	vim.o.spelllang = "en_us"

	vim.diagnostic.config({
		severity_sort = true,
		update_in_insert = true,
		virtual_lines = true,
	})
end
