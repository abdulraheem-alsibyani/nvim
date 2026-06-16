-- Leader keymaps setter before lazy.setup

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Bootstrap lazy.nvim

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({

	-- Neovim-aware Lua LSP (kills the "undefined global vim" warnings)
	{ "folke/lazydev.nvim", ft = "lua", opts = {} },

	-- lua functions that many plugins use
	"nvim-lua/plenary.nvim",

	"folke/tokyonight.nvim", -- preferred colorscheme

	-- tmux & split window navigation
	"christoomey/vim-tmux-navigator",

	"szw/vim-maximizer", -- maximizes and restores current window

	-- essential plugins
	"tpope/vim-surround",
	"vim-scripts/ReplaceWithRegister",

	-- commenting with gc
	"numToStr/Comment.nvim",

	-- file explorer
	"nvim-tree/nvim-tree.lua",

	-- icons
	"kyazdani42/nvim-web-devicons",

	-- statusline
	"nvim-lualine/lualine.nvim",

	-- fuzzy finding w/ telescope
	{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
	{ "nvim-telescope/telescope.nvim", branch = "0.1.x" },

	-- autocompletion
	"hrsh7th/nvim-cmp",
	"hrsh7th/cmp-buffer",
	"hrsh7th/cmp-path",

	-- snippets
	"L3MON4D3/LuaSnip",
	"saadparwaiz1/cmp_luasnip",
	"rafamadriz/friendly-snippets",

	-- managing & installing lsp servers, linters & formatters
	"williamboman/mason.nvim",
	"williamboman/mason-lspconfig.nvim",

	-- configuring lsp servers
	"neovim/nvim-lspconfig",
	"hrsh7th/cmp-nvim-lsp",
	{
		"glepnir/lspsaga.nvim",
		branch = "main",
		dependencies = {
			{ "nvim-tree/nvim-web-devicons" },
			{ "nvim-treesitter/nvim-treesitter" },
		},
	},
	"onsails/lspkind.nvim",

	-- formatting & linting
	"jayp0521/mason-null-ls.nvim",
	{ "nvimtools/none-ls.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
	"nvimtools/none-ls-extras.nvim",

	-- treesitter configuration
	{ "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },

	-- auto closing
	"windwp/nvim-autopairs",
	{ "windwp/nvim-ts-autotag", dependencies = "nvim-treesitter/nvim-treesitter" },

	-- git integration
	"lewis6991/gitsigns.nvim",

	-- plugins
	require("CS.plugins.lazygit"),

	-- AI autocompletion
	require("CS.plugins.supermaven"),
}, {
	-- lazy.nvim options
	install = { colorscheme = { "tokyonight" } },
	checker = { enabled = false },
	change_detection = { notify = false },
})
