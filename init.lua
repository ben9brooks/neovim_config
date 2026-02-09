-- number lines
vim.opt.number = true
vim.g.mapleader = " "
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.termguicolors = true
vim.wo.relativenumber = true

vim.pack.add{
    { src = 'https://github.com/neovim/nvim-lspconfig' },
    { src = 'https://github.com/mason-org/mason.nvim' },
    { src = 'https://github.com/mason-org/mason-lspconfig.nvim' },
	{ src = 'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim' },
	{ src = 'https://github.com/hrsh7th/nvim-cmp' },
	{ src = 'https://github.com/hrsh7th/cmp-nvim-lsp' },
	{ src = 'https://github.com/hrsh7th/cmp-buffer' },
	{ src = 'https://github.com/nvim-treesitter/nvim-treesitter', run = ':TSUpdate' },
	{ src = "https://github.com/yonatan-perel/lake-dweller.nvim" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/nvim-mini/mini.pairs" },
	{ src = "https://github.com/echasnovski/mini.surround"}
}

-- LSP list! Match with treesitter!
require('mason').setup()
require('mason-lspconfig').setup()
require('mason-tool-installer').setup({
	ensure_installed = {
		"lua_ls",
		"stylua",
		"jdtls",
		"gopls",
		"pyright",
		"html-lsp",
		"css-lsp",
		"ts_ls"
	}
})

-- misc
require('oil').setup()
require('mini.pairs').setup() 
require('mini.surround').setup() --saiw)

-- tresitter
-- need a C compiler, using zig on windows
require('nvim-treesitter.install').compilers = { "zig" }
require('nvim-treesitter.config').setup({
  ensure_installed = { "go", "lua", "python", "javascript", "typescript", "html", "css", "java" },
  highlight = { enable = true },
})

-- Addressing weird lua_ls issues
vim.lsp.config('lua_ls', {
	settings = {
		Lua = {
			runtime = {
				version = 'LuaJIT',
			},
			diagnostics = {
				globals = {
					'vim',
					'require'
				},
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
			},
			telemetry = {
				enable = false,
			},
		},
	},
})

-- cmp
local cmp = require('cmp')
cmp.setup({
  mapping = {
    ['<Tab>'] = cmp.mapping.select_next_item(),
    ['<S-Tab>'] = cmp.mapping.select_prev_item(), -- Shift-Tab
    ['<CR>'] = cmp.mapping.confirm({ select = true }), --Enter
  },
  sources = {
    { name = 'nvim_lsp' },
    { name = 'buffer' },
  },
})

-- colorscheme
require("lake-dweller").setup({
    transparent = false,       -- transparent background off
    italics = true,            -- enable italic text
    float_background = false,  -- floating windows use normal bg
})

-- Activate the colorscheme
vim.cmd.colorscheme("lake-dweller")

-- keymaps
local opts = { noremap=true, silent=true }
vim.api.nvim_set_keymap('n', '<space>e', '<cmd>lua vim.diagnostic.open_float()<CR>', opts)

-- copy-paste like normal
vim.opt.clipboard = "unnamedplus"
vim.api.nvim_set_keymap('n', '<C-c>', '"+y', opts)
vim.api.nvim_set_keymap('n', '<C-v>', '"+p', opts)

vim.api.nvim_set_keymap('v', '<C-c>', '"+y', opts)

vim.api.nvim_set_keymap('i', '<C-v>', '<C-r>+', opts)


