-- Icon support
do
	vim.pack.add({ "https://github.com/nvim-mini/mini.nvim" })
	require("mini.icons").setup()
	MiniIcons.mock_nvim_web_devicons()
end

-- Status line
do
	require("mini.statusline").setup({ use_icons = true })
end

-- Git integration
do
	vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })
	require("gitsigns").setup({})
end

-- Indent style detection
do
	vim.pack.add({ "https://github.com/NMAC427/guess-indent.nvim" })
	require("guess-indent").setup({})
end

-- Highlight note comments
do
	vim.pack.add({ "https://github.com/folke/todo-comments.nvim" })
	require("todo-comments").setup({})
end

-- Integrated terminal
do
	vim.pack.add({ "https://github.com/akinsho/toggleterm.nvim" })
	require("toggleterm").setup({
		open_mapping = "<C-x>",
		direction = "float",
	})
end

-- File browser
do
	vim.pack.add({
		{ src = "https://github.com/nvim-neo-tree/neo-tree.nvim", version = vim.version.range("*") },
		"https://github.com/nvim-lua/plenary.nvim",
		"https://github.com/MunifTanjim/nui.nvim",
	})
	require("neo-tree").setup({
		filesystem = {
			filtered_items = {
				visible = true,
			},
		},
	})
	vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle right<LF>", { desc = "N[e]o tree" })
end

-- Show pending key binds
do
	vim.pack.add({ "https://github.com/folke/which-key.nvim" })
	require("which-key").setup({
		delay = 0,
		icons = { mappings = true },
	})
end

-- Tool management
do
	vim.pack.add({
		"https://github.com/neovim/nvim-lspconfig",
		"https://github.com/mason-org/mason.nvim",
		"https://github.com/mason-org/mason-lspconfig.nvim",
		"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
	})
	require("mason").setup({})
	require("mason-lspconfig").setup({
		automatic_enable = true,
	})
end

-- Automatic formatting
do
	vim.pack.add({ "https://github.com/stevearc/conform.nvim" })
	require("conform").setup({
		format_on_save = {},
		formatters_by_ft = {
			nix = { "alejandra" },
			python = { "ruff_fix", "ruff_organize_imports", "ruff_format" },
		},
		default_format_opts = { lsp_format = "fallback" },
	})
	vim.keymap.set({ "n", "v" }, "<leader>f", function()
		require("conform").format({ async = true })
	end, { desc = "[F]ormat buffer" })
end

-- LSP status updates
do
	vim.pack.add({ "https://github.com/j-hui/fidget.nvim" })
	require("fidget").setup({})
end

-- Color in color codes and names
do
	vim.pack.add({ "https://github.com/brenoprata10/nvim-highlight-colors" })
	require("nvim-highlight-colors").setup({})
end

-- Tab bar for editing multiple files in a session
do
	vim.pack.add({ "https://github.com/romgrk/barbar.nvim" })
	require("barbar").setup({})
	local opts = { noremap = true, silent = true }
	vim.keymap.set("n", "<leader>c", "<cmd>BufferClose<LF>", opts)
	vim.keymap.set("n", "[b", "<cmd>BufferPrevious<LF>")
	vim.keymap.set("n", "]b", "<cmd>BufferNext<LF>")
end

-- Snippets
do
	vim.pack.add({ "https://github.com/L3MON4D3/LuaSnip" })
	require("luasnip").setup({})
	vim.pack.add({ "https://github.com/rafamadriz/friendly-snippets" })
	require("luasnip.loaders.from_vscode").lazy_load()
end

-- Auto complete
do
	vim.pack.add({ "https://github.com/saghen/blink.lib", "https://github.com/saghen/blink.cmp" })
	local cmp = require("blink.cmp")
	cmp.build():pwait()
	cmp.setup()
end

-- Search
do
	vim.pack.add({
		"https://github.com/nvim-lua/plenary.nvim",
		"https://github.com/nvim-telescope/telescope.nvim",
		"https://github.com/nvim-telescope/telescope-ui-select.nvim",
		"https://github.com/nvim-telescope/telescope-fzf-native.nvim",
	})
	require("telescope").setup({})

	-- Enable Telescope extensions if they are installed
	pcall(require("telescope").load_extension, "fzf")
	pcall(require("telescope").load_extension, "ui-select")

	-- Main Telescope binds
	local builtin = require("telescope.builtin")
	vim.keymap.set("n", "<leader>sh", builtin.help_tags, { desc = "[S]earch [H]elp" })
	vim.keymap.set("n", "<leader>sk", builtin.keymaps, { desc = "[S]earch [K]eymaps" })
	vim.keymap.set("n", "<leader>sf", builtin.find_files, { desc = "[S]earch [F]iles" })
	vim.keymap.set({ "n", "v" }, "<leader>sw", builtin.grep_string, { desc = "[S]earch current [W]ord" })
	vim.keymap.set("n", "<leader>sg", builtin.live_grep, { desc = "[S]earch by [G]rep" })
	vim.keymap.set("n", "<leader>sd", builtin.diagnostics, { desc = "[S]earch [D]iagnostics" })
	vim.keymap.set("n", "<leader>sr", builtin.resume, { desc = "[S]earch [R]esume" })
	vim.keymap.set("n", "<leader>sc", builtin.commands, { desc = "[S]earch [C]ommands" })
	vim.keymap.set(
		"n",
		"<leader>/",
		builtin.current_buffer_fuzzy_find,
		{ desc = "[/] Fuzzily search in current buffer" }
	)

	-- Add Telescope-based LSP pickers when an LSP attaches to a buffer.
	vim.api.nvim_create_autocmd("LspAttach", {
		group = vim.api.nvim_create_augroup("telescope-lsp-attach", { clear = true }),
		callback = function(event)
			local buf = event.buf

			vim.keymap.set("n", "grr", builtin.lsp_references, { buffer = buf, desc = "[G]oto [R]eferences" })
			vim.keymap.set("n", "gri", builtin.lsp_implementations, { buffer = buf, desc = "[G]oto [I]mplementation" })
			vim.keymap.set("n", "grd", builtin.lsp_definitions, { buffer = buf, desc = "[G]oto [D]efinition" })
			vim.keymap.set("n", "gO", builtin.lsp_document_symbols, { buffer = buf, desc = "Open Document Symbols" })
			vim.keymap.set(
				"n",
				"gW",
				builtin.lsp_dynamic_workspace_symbols,
				{ buffer = buf, desc = "Open Workspace Symbols" }
			)
			vim.keymap.set(
				"n",
				"grt",
				builtin.lsp_type_definitions,
				{ buffer = buf, desc = "[G]oto [T]ype Definition" }
			)
		end,
	})
end

-- Theme
do
	vim.pack.add({ "https://github.com/folke/tokyonight.nvim" })
	require("tokyonight").setup({
		transparent = true,
		styles = {
			sidebars = "transparent",
			float = "transparent",
		},
	})
	vim.cmd.colorscheme("tokyonight")
end

-- Improved tree-sitter integration
do
	vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })
	require("nvim-treesitter").setup({})
end
