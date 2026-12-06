-- lspconfig.lua (for Neovim 0.11+)
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.offsetEncoding = { "utf-16" }

-- Bridge blink.cmp autocomplete
local blink_status, blink = pcall(require, "blink.cmp")
if blink_status then
	capabilities = blink.get_lsp_capabilities(capabilities)
end

-- Configure servers using vim.lsp.config
vim.lsp.config.basedpyright = {
	capabilities = capabilities,
	settings = {
		basedpyright = {
			analysis = {
				autoSearchPaths = false, -- Prevent aggressive workspace scanning
				diagnosticMode = "openFilesOnly", -- Only analyze open files (huge speedup)
				typeCheckingMode = "basic",
				useLibraryCodeForTypes = true,
			},
		},
	},
}

vim.lsp.config.biome = {
	capabilities = capabilities,
	settings = {
		formatter = {
			indentWidth = 4,
			semicolons = "asNeeded",
		},
	},
}

vim.lsp.config.ruff = {
    capabilities = capabilities,
    on_attach = function(client)
        client.server_capabilities.hoverProvider = false
    end,
}

vim.lsp.config.gopls = {
    capabilities = capabilities,
    settings = {
        gopls = {
            staticcheck = true,
        },
    },
}

-- Simple servers with default config
local simple_servers = {
    "bashls",
    "clangd",
    "css_variables",
    "cssls",
    "lua_ls",
    "markdown_oxide",
    "marksman",
    "texlab",
    "ts_ls",
}

for _, server in ipairs(simple_servers) do
    vim.lsp.config[server] = {
        capabilities = capabilities,
    }
end

vim.lsp.enable({
    "basedpyright",
    "bashls",
    "biome",
    "clangd",
    "css_variables",
    "cssls",
    "gopls",
    "lua_ls",
    "markdown_oxide",
    "marksman",
    "ruff",
    "texlab",
    "ts_ls",
})
