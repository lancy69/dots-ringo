-- =============================================================================
-- SECTION 1: Basics
-- Core settings, globals and options.
-- =============================================================================

-- Experimental. Load modules faster.
vim.loader.enable()

-- Use different leader keys.
-- NOTE: Set before loading plugins for them to use correct leader keys.
vim.g.mapleader = " "
vim.g.maplocalleader = ";"

-- Yes, I use NeoVim with a mouse!
-- I betrayed the sacred Vim cult, and should be banished to the VSCode hell.
vim.opt.mouse = "a"

-- Enable relative line numbers for better navigation.
vim.opt.number = true
vim.opt.relativenumber = true

-- Keep a margin when scrolling.
vim.opt.scrolloff = 10

-- Tell me where I am by drawing a cursorline.
vim.opt.cursorline = true

-- Use a sane value for indentations.
vim.opt.tabstop = 4
vim.opt.shiftwidth = 0

-- Visually indent wrapped lines.
vim.opt.breakindent = true

-- Enable undo/redo changes even after closing and reopening a file.
vim.opt.undofile = true

-- Make searches case-insensitive UNLESS patterns contain capital letters.
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Split new panes to down/right instead of up/left.
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Always draw signcolumn to prevent inconsistent padding for sign/nosign.
vim.opt.signcolumn = "yes"

-- Ask the user for actions instead of throwing an error.
vim.opt.confirm = true

-- Draw borders to indicate floating windows.
vim.opt.winborder = "rounded"

-- Mark non-visible characters like tabs and spaces.
vim.opt.list = true
vim.opt.listchars = { lead = "·", nbsp = "␣", tab = "» ", trail = "~" }

-- Hide end-of-buffer markers.
vim.opt.fillchars:append({ eob = " " })

-- =============================================================================
-- SECTION 2: Keymaps
-- General keymaps that make life easier. Plugins should set their own keymaps.
-- =============================================================================

-- Navigate through wrapped lines like actual lines.
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true })
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true })

-- Highlights become useless when desired patterns are found.
vim.keymap.set("n", "<Esc>", "<Cmd>nohlsearch<CR>", { desc = "Clear highlights." })

-- Delete inactive plugins. Disk space matter.
vim.keymap.set("n", "<Leader>dp", function()
	vim.pack.del(vim.iter(vim.pack.get())
		:filter(function(x) return not x.active end)
		:map(function(x) return x.spec.name end)
		:totable()
	)
end, {
	desc = "Delete inactive plugins.",
})

-- List plugins.
vim.keymap.set("n", "<Leader>lp", function() vim.pack.update(nil, { offline = true }) end, { desc = "List plugins." })

-- Update plugins (with a confirmation buffer).
vim.keymap.set("n", "<Leader>up", vim.pack.update, { desc = "Update plugins." })

-- Replace all instances of the word under cursor.
vim.keymap.set("n", "<Leader>r", [[:%s/\<<C-r><C-w>\>//g<Left><Left>]], { desc = "Replace word globally." })

-- Source current buffer, useful for testing configs.
vim.keymap.set("n", "<Leader>s", "<Cmd>source<CR>", { desc = "Source current buffer." })

-- Delete current buffer.
vim.keymap.set("n", "<Leader>x", "<Cmd>bdelete<CR>", { desc = "Delete current buffer." })

-- =============================================================================
-- SECTION 3: UI/UX
-- A good editor can also be a good-looking editor.
-- =============================================================================

-- tokyonight
-- A clean, dark colorscheme, source of asthetics.
vim.pack.add({{
	name = "tokyonight",
	src = "https://github.com/folke/tokyonight.nvim",
}})
require("tokyonight").setup({
	style = "night",
	transparent = not vim.g.neovide,
	styles = {
		sidebars = "transparent",
		floats = "transparent",
	},
	on_colors = function(c)
		c.bg_statusline = "NONE"
	end,
	on_highlights = function(hl, c)
		-- hl.BufferLineIndicatorSelected = {
		-- 	bg = c.bg,
		-- 	fg = c.git.change,
		-- }
		hl["@comment.documentation"] = {
			fg = c.dark5,
			italic = true,
		}
		hl["@lsp.typemod.comment.documentation"] = {
			link = "@comment.documentation",
		}
	end,
})
vim.cmd.colorscheme("tokyonight")

-- mini
-- A collection of small, focused modules.
vim.pack.add({{
	name = "mini",
	src = "https://github.com/nvim-mini/mini.nvim",
}})
require("mini.icons").setup({
	default = {
		directory = { hl = "MiniIconsBlue" },
	},
	file = {
		["LICENSE"] = { hl = "MiniIconsYellow" },
		["config"] = { glyph = "󰒓" },
		["init.lua"] = { glyph = "󰢱", hl = "MiniIconsBlue" },
	},
	filetype = {
		["ghostty"] = { glyph = "", hl = "MiniIconsBlue" },
		["lua"] = { hl = "MiniIconsBlue" },
		["typst"] = { glyph = "" },
	}
})
MiniIcons.mock_nvim_web_devicons()

-- bufferline
-- Most popular and mature tabline for NeoVim.
vim.pack.add({{
	name = "bufferline",
	src = "https://github.com/akinsho/bufferline.nvim",
}})
require("bufferline").setup({
	options = {
		separator_style = { "", "" },
	},
	-- highlights = {
	-- 	fill = {
	-- 		bg = {
	-- 			attribute = "bg",
	-- 			highlight = "Pmenu",
	-- 		}
	-- 	},
	-- },
})

local opts = { noremap = true, silent = true }
vim.keymap.set("n", "<Leader>1", "<Cmd>BufferLineGoToBuffer 1<CR>", opts)
vim.keymap.set("n", "<Leader>2", "<Cmd>BufferLineGoToBuffer 2<CR>", opts)
vim.keymap.set("n", "<Leader>3", "<Cmd>BufferLineGoToBuffer 3<CR>", opts)
vim.keymap.set("n", "<Leader>4", "<Cmd>BufferLineGoToBuffer 4<CR>", opts)
vim.keymap.set("n", "<Leader>5", "<Cmd>BufferLineGoToBuffer 5<CR>", opts)
vim.keymap.set("n", "<Leader>6", "<Cmd>BufferLineGoToBuffer 6<CR>", opts)
vim.keymap.set("n", "<Leader>7", "<Cmd>BufferLineGoToBuffer 7<CR>", opts)
vim.keymap.set("n", "<Leader>8", "<Cmd>BufferLineGoToBuffer 8<CR>", opts)
vim.keymap.set("n", "<Leader>9", "<Cmd>BufferLineGoToBuffer 9<CR>", opts)
vim.keymap.set("n", "<Leader>0", "<Cmd>BufferLineGoToBuffer -1<CR>", opts)
vim.keymap.set("n", "<Leader>[b", "<Cmd>BufferLineCyclePrev<CR>", opts)
vim.keymap.set("n", "<Leader>]b", "<Cmd>BufferLineCycleNext<CR>", opts)
vim.keymap.set("n", "<Leader>{B", "<Cmd>BufferLineMovePrev<CR>", opts)
vim.keymap.set("n", "<Leader>}B", "<Cmd>BufferLineMoveNext<CR>", opts)

-- lualine
-- A blazing fast and easy to configure Neovim statusline.
vim.opt.showmode = false
vim.pack.add({{
	name = "lualine",
	src = "https://github.com/nvim-lualine/lualine.nvim",
}})

require("lualine").setup({
	options = {
		component_separators = { left = " ", right = " " },
		secton_separators = { left = "", right = "" },
	},
	sections = {
		lualine_a = { { "mode", separator = { left = "", right = "" } } },
		lualine_b = { { "branch", "diff", "diagnostics", separator = { right = "" } } },
		lualine_c = { "filename" },
		lualine_x = { "filetype" },
		lualine_y = { { "progress", separator = { left = "" } } },
		lualine_z = { { "location", separator = { left = "", right = "" } } },
	},
})

-- alpha
-- Fancy startup dashboard. Stay cool.
vim.pack.add({{
	name = "alpha",
	src = "https://github.com/goolord/alpha-nvim",
}})
local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")
dashboard.section.header.val = {
	"                                                                       ",
	"                                                                       ",
	"                                                                     ",
	"       ████ ██████           █████      ██                     ",
	"      ███████████             █████                             ",
	"      █████████ ███████████████████ ███   ███████████   ",
	"     █████████  ███    █████████████ █████ ██████████████   ",
	"    █████████ ██████████ █████████ █████ █████ ████ █████   ",
	"  ███████████ ███    ███ █████████ █████ █████ ████ █████  ",
	" ██████  █████████████████████ ████ █████ █████ ████ ██████ ",
	"                                                                       ",
	"                                                                       ",
	"                                                                       ",
}
dashboard.section.buttons.val = {
	dashboard.button("a", "󰛭  All Files", "<Cmd>Telescope find_files hidden=true<CR>"),
	dashboard.button("b", "󰝰  Browse Files", "<Cmd>Oil<CR>"),
	dashboard.button("e", "󱇧  Edit File", "<Cmd>enew <BAR> startinsert<CR>"),
	dashboard.button("f", "󰍉  Find File", "<Cmd>Telescope find_files<CR>"),
	dashboard.button("g", "󰑑  Grep Pattern", "<Cmd>Telescope live_grep<CR>"),
	dashboard.button("h", "󰡯  Help Docs", "<Cmd>Telescope help_tags<CR>"),
	dashboard.button("o", "󱋡  Old Files", "<Cmd>Telescope oldfiles<CR>"),
	dashboard.button("q", "󰅙  Quit NeoVim", "<Cmd>qa<CR>"),
}
alpha.setup(dashboard.opts)

-- gitsigns
-- Shows Git changes in the sign column and provides Git-aware actions.
vim.pack.add({{
	name = "gitsigns",
	src = "https://github.com/lewis6991/gitsigns.nvim",
}})
require("gitsigns").setup()

-- todo-comments
-- Highlights and searches TODO-style annotations in comments.
vim.pack.add({{
	name = "todo-comments",
	src = "https://github.com/folke/todo-comments.nvim",
}})
require("todo-comments").setup({ signs = false })

-- colorizer
-- Automatically show previews for text representing colors.
vim.pack.add({{
	name = "colorizer",
	src = "https://github.com/catgoose/nvim-colorizer.lua",
}})
require("colorizer").setup({
	filetypes = {
		"css",
		"html",
	},
	display = {
		mode = "virtualtext",
		virtualtext = {
			char = "󱓻",
			position = "after",
		},
	}
})

-- guess-indent
-- Automatically detects indentation settings for each buffer.
vim.pack.add({{
	name = "guess-indent",
	src = "https://github.com/nmac427/guess-indent.nvim",
}})
require("guess-indent").setup({})

-- =============================================================================
-- SECTION 4: Search & Navigation
-- Traverse on the filetree, search for the target.
-- =============================================================================

-- oil
-- A file explorer that lets directories be edited like normal buffers.
vim.pack.add({{
	name = "oil",
	src = "https://github.com/stevearc/oil.nvim",
}})
require("oil").setup()
vim.keymap.set("n", "-", "<Cmd>Oil<CR>", { desc = "Open parent directory." })

-- telescope
-- A highly extensible fuzzy finder for files, text, and more.
local telescope_plugins = {{
	name = "plenary",
	src = "https://github.com/nvim-lua/plenary.nvim",
}, {
	name = "telescope",
	src = "https://github.com/nvim-telescope/telescope.nvim",
}}

if vim.fn.executable("make") == 1 then
	table.insert(telescope_plugins, {
		name = "telescope-fzf-native",
		src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
	})
	vim.api.nvim_create_autocmd("PackChanged", {
		group = vim.api.nvim_create_augroup("plugins-build", { clear = false }),
		callback = function(ev)
			local kind = ev.data.kind
			if kind ~= "install" and kind ~= "update" then return end

			local name = ev.data.spec.name
			if name == "telescope-fzf-native" then
				local result = vim.system({ "make" }, { cwd = ev.data.path }):wait(300000)
				if result.code ~= 0 then
					local stdout = result.stdout or ""
					local stderr = result.stderr or ""
					local note = stderr ~= "" and stderr or stdout
					vim.notify("Build failed for telescope-fzf-native:\n" .. note, vim.log.levels.ERROR)
				else
					vim.notify("Build succeeded for telescope-fzf-native.")
				end
			end
		end,
	})
end

vim.pack.add(telescope_plugins)
require("telescope").setup({})

local tb = require("telescope.builtin")
vim.keymap.set("n", "<Leader>fa", function() tb.find_files({ hidden = true }) end, { desc = "Find all files." })
vim.keymap.set("n", "<Leader>fb", tb.buffers, { desc = "Find buffers." })
vim.keymap.set("n", "<Leader>fd", tb.buffers, { desc = "Find diagnostics." })
vim.keymap.set("n", "<Leader>ff", tb.find_files, { desc = "Find files." })
vim.keymap.set("n", "<Leader>fg", tb.live_grep, { desc = "Find patterns." })
vim.keymap.set("n", "<Leader>fh", tb.help_tags, { desc = "Find help text." })
vim.keymap.set("n", "<Leader>fo", tb.oldfiles, { desc = "Find old (recent) files." })

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("telescope-lsp-attach", {}),
	callback = function(ev)
		vim.keymap.set("n", "<Leader>ld", tb.lsp_definitions, { buf = ev.buf, desc = "Find LSP definitions." })
		vim.keymap.set("n", "<Leader>lr", tb.lsp_references, { buf = ev.buf, desc = "Find LSP references." })
	end,
})

-- =============================================================================
-- SECTION 5: Treesitter & LSP
-- Add language intelligence: diagnostics, navigation, refactoring.
-- =============================================================================

-- treesitter
-- Integrate tree-sitter into NeoVim.
vim.api.nvim_create_autocmd("PackChanged", {
	group = vim.api.nvim_create_augroup("plugins-build", { clear = false }),
	callback = function(ev)
		local kind = ev.data.kind
		if kind ~= "install" and kind ~= "update" then return end

		local name = ev.data.spec.name
		if name == "treesitter" then
			if not ev.data.active then vim.cmd.packadd("treesitter") end
			vim.cmd("TSUpdate")
		end
	end,
})

vim.pack.add({{
	name = "treesitter",
	src = "https://github.com/nvim-treesitter/nvim-treesitter",
}})
local treesitter = require("nvim-treesitter")
treesitter.install({ "lua", "luadoc", "vim", "vimdoc" })

local available_parsers = treesitter.get_available()
vim.api.nvim_create_autocmd("FileType", {
	callback = function(ev)
		local buf, filetype = ev.buf, ev.match
		local lang = vim.treesitter.language.get_lang(filetype)
		if not lang then return end

		local installed_parsers = require("nvim-treesitter").get_installed("parsers")
		if vim.tbl_contains(available_parsers, lang) and
			not vim.tbl_contains(installed_parsers, lang) then
				treesitter.install(lang):wait(300000)
		end
		if vim.treesitter.language.add(lang) then
			vim.treesitter.start(buf, lang)
		end
	end
})

-- mason
-- Install and manage LSP servers, DAP servers, linters, and formatters.
vim.pack.add({{
	name = "lspconfig",
	src = "https://github.com/neovim/nvim-lspconfig",
}, {
	name = "mason",
	src = "https://github.com/mason-org/mason.nvim",
}, {
	name = "mason-lspconfig",
	src = "https://github.com/mason-org/mason-lspconfig.nvim",
}})

vim.lsp.config("tinymist", {
	settings = {
		exportTarget = "html",
		typstExtraArgs = { "--features=html" },
	},
})

require("mason").setup()
require("mason-lspconfig").setup({
	ensure_installed = {
		"cssls",
		"denols",
		"gh_actions_ls",
		"html",
		"jsonls",
		"lua_ls",
		"perlnavigator",
		"ruby_lsp",
		"ruff",
		"tinymist",
		"ts_ls",
		"ty",
		"vimls",
		"yamlls",
	}
})

-- Explicitly enable sourcekit LSP that comes with Swift SDK.
vim.lsp.enable("sourcekit")

-- =============================================================================
-- SECTION 6: Autocomplete & Snippets.
-- I am too lazy to type everything myself.
-- =============================================================================

-- blink-cmp
-- Fastest completion plugin.
vim.pack.add({{
	name = "blink-lib",
	src = "https://github.com/saghen/blink.lib",
}, {
	name = "blink-cmp",
	src = "https://github.com/Saghen/blink.cmp",
}})

local cmp = require("blink.cmp")
cmp.build():pwait()
cmp.setup()

-- =============================================================================
-- SECTION 7: Language-Specific
-- Every language deserves their own candies.
-- =============================================================================

-- Lua
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "lua" },
	callback = function(_)
		vim.opt_local.tabstop = 2
	end
})

-- Markdown
vim.api.nvim_create_autocmd("PackChanged", {
	group = vim.api.nvim_create_augroup("plugins-build", { clear = false }),
	callback = function(ev)
		local kind = ev.data.kind
		if kind ~= "install" and kind ~= "update" then return end

		local name = ev.data.spec.name
		if name == "markdown-preview" then
			if not ev.data.active then vim.cmd.packadd("markdown-preview") end
			vim.fn["mkdp#util#install"]()
		end
	end
})

vim.pack.add({{
	name = "markdown-preview",
	src = "https://github.com/iamcco/markdown-preview.nvim",
}})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "markdown" },
	callback = function(_)
		vim.keymap.set("n", "<LocalLeader>p", "<Cmd>MarkdownPreviewToggle<CR>", { desc = "Toggle Markdown preview." })
	end
})

-- Rust
vim.pack.add({{
	name = "rustacean",
	src = "https://github.com/mrcjkb/rustaceanvim",
	version = vim.version.range('^9'),
}})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "rust" },
	callback = function(ev)
		-- Override Neovim's built-in hover keymap with rustaceanvim's hover actions
		vim.keymap.set("n", "K", function() vim.cmd.RustLsp({ "hover", "actions" }) end, { buf = ev.buf, silent = true })
	end
})

-- Typst
vim.pack.add({{
	name = "typst-preview",
	src = "https://github.com/chomosuke/typst-preview.nvim",
}})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "typst" },
	callback = function(ev)
		vim.opt_local.tabstop = 2
		require("typst-preview").setup({
			invert_colors = "auto",
		})
		vim.keymap.set("n", "<LocalLeader>c", function()
			local root = vim.fn.getcwd()
			local file = vim.api.nvim_buf_get_name(0)
			if file == "" then
				vim.notify("No file name for current buffer.", vim.log.levels.ERROR)
				return
			end
			vim.system({ "typst", "compile", "--root", root, file }, { text = true }, function(cmd)
				vim.schedule(function()
					if cmd.code == 0 then
						vim.notify("Typst compiled: " .. vim.fn.fnamemodify(file, ":t"), vim.log.levels.INFO)
					else
						vim.notify(cmd.stderr, vim.log.levels.ERROR)
					end
				end)
			end)
		end, {
			buf = ev.buf,
			desc = "Compile current Typst file."
		})
		vim.keymap.set("n", "<LocalLeader>p", "<Cmd>TypstPreviewToggle<CR>", {
			buf = ev.buf,
			desc = "Toggle Typst preview.",
		})
	end
})

-- vim:noet:sts=2:sw=2:ts=2
