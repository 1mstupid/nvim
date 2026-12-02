vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

-- LSP keymaps and format-on-save, applied per attached client.
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local function keymap(lhs, rhs, desc, mode)
			mode = mode or "n"

			vim.keymap.set(mode, lhs, rhs, {
				buffer = args.buf,
				desc = desc,
			})
		end

		local client = vim.lsp.get_client_by_id(args.data.client_id)

		if client == nil then
			return
		end

		if client:supports_method("textDocument/signatureHelp") then
			local blink_window = require("blink.cmp.completion.windows.menu")

			local blink = require("blink.cmp")

			keymap("K", function()
				if blink_window.win:is_open() then
					blink.hide()
				end

				vim.lsp.buf.signature_help()
			end, "signature help", "i")
		end

		if client:supports_method("textDocument/definition") then
			-- NOTE: references FzfLua, which is not in any spec yet.
			keymap("<leader>gD", "<cmd>FzfLua lsp_definitions<cr>", "Peek definition")
		end

		if client:supports_method("textDocument/formatting") then
			vim.api.nvim_create_autocmd("BufWritePre", {
				buffer = args.buf,
				callback = function()
					vim.lsp.buf.format({
						bufnr = args.buf,
						id = client.id,
					})
				end,
			})
		end
	end,
})

-- Lua language server
vim.lsp.config("lua_ls", {
	on_init = function(client)
		local path = client.workspace_folders
			and client.workspace_folders[1]
			and client.workspace_folders[1].name

		if not path then
			client.config.settings = vim.tbl_deep_extend("force", client.config.settings or {}, {
				Lua = {
					runtime = {
						version = "LuaJIT",
					},
					workspace = {
						checkThirdParty = false,
						library = {
							vim.env.VIMRUNTIME,
							"${3rd}/luv/library",
						},
					},
				},
			})

			client.notify(vim.lsp.protocol.Methods.workspace_didChangeConfiguration, {
				settings = client.config.settings,
			})
		end

		return true
	end,

	settings = {
		Lua = {
			format = {
				enable = false,
			},
			hint = {
				enable = true,
				arrayIndex = "Disable",
			},
			completion = {
				callSnippet = "Replace",
			},
		},
	},
})

vim.lsp.enable("lua_ls")

-- Treesitter (main branch). Parser install/update is handled by the
-- PackChanged hook in plugins/init.lua.
local ts_languages = {
	"bash",
	"nix",
	"html",
	"svelte",
	"latex",
	"javascript",
	"json",
	"lua",
	"markdown",
	"markdown_inline",
	"query",
	"regex",
	"tsx",
	"typescript",
	"python",
	"vim",
	"yaml",
}

local treesitter = require("nvim-treesitter")

treesitter.setup({
	install_dir = vim.fn.stdpath("data") .. "/site",
})

treesitter.install(ts_languages)
