local data_path = vim.fn.stdpath("data")
local mason_packages_path = data_path .. "/mason/packages"
local vue_typescript_plugin_path = mason_packages_path .. "/vue-language-server/node_modules/@vue/typescript-plugin"

return {
	tinymist = {
		settings = {
			formatterMode = "typstyle",
			exportPdf = "disable",
			semanticTokens = "disable",
		},
	},
	biome = {
		filetypes = {
			"astro",
			"css",
			"graphql",
			"html",
			"javascript",
			"javascriptreact",
			"json",
			"jsonc",
			"typescript",
			"typescript.tsx",
			"typescriptreact",
			"vue",
		},
	},
	ts_ls = {
		on_attach = function(client)
			client.server_capabilities.documentFormattingProvider = false
			client.server_capabilities.documentRangeFormattingProvider = false
		end,
		-- `vue_ls` forwards TS requests to a TS server attached to the same buffer.
		-- Attach `ts_ls` to Vue SFCs and load Vue's TS plugin from Mason.
		init_options = {
			plugins = {
				{
					name = "@vue/typescript-plugin",
					location = vue_typescript_plugin_path,
					languages = { "javascript", "typescript", "vue" },
				},
			},
		},
		filetypes = {
			"javascript",
			"javascriptreact",
			"typescript",
			"typescriptreact",
			"vue",
		},
	},
	cssls = {},
	clangd = {},
	emmet_ls = {},
	intelephense = {
		settings = {
			intelephense = {
				telemetry = { enabled = false },
				environment = {
					phpVersion = "8.3.0",
					-- nvim does not expand ${workspaceFolder}: absolute path.
					includePaths = {
						"/home/gooseob/projects/wp/vendor/php-stubs/woocommerce-stubs/woocommerce-stubs.php",
					},
				},
				-- 'stubs' replaces the default list, so the full list +
				-- "wordpress" (built-in WP core stubs) is required.
				stubs = {
					"apache",
					"bcmath",
					"bz2",
					"calendar",
					"com_dotnet",
					"Core",
					"ctype",
					"curl",
					"date",
					"dba",
					"dom",
					"enchant",
					"exif",
					"FFI",
					"fileinfo",
					"filter",
					"fpm",
					"ftp",
					"gd",
					"gettext",
					"gmp",
					"hash",
					"iconv",
					"imap",
					"intl",
					"json",
					"ldap",
					"libxml",
					"mbstring",
					"meta",
					"mysqli",
					"oci8",
					"odbc",
					"openssl",
					"pcntl",
					"pcre",
					"PDO",
					"pdo_ibm",
					"pdo_mysql",
					"pdo_pgsql",
					"pdo_sqlite",
					"pgsql",
					"Phar",
					"posix",
					"pspell",
					"readline",
					"Reflection",
					"session",
					"shmop",
					"SimpleXML",
					"snmp",
					"soap",
					"sockets",
					"sodium",
					"SPL",
					"sqlite3",
					"standard",
					"superglobals",
					"sysvmsg",
					"sysvsem",
					"sysvshm",
					"tidy",
					"tokenizer",
					"xml",
					"xmlreader",
					"xmlrpc",
					"xmlwriter",
					"xsl",
					"Zend OPcache",
					"zip",
					"zlib",
					"wordpress",
				},
			},
		},
	},
	svelte = {},
	tailwindcss = {},
	jsonls = {
		settings = {
			json = {
				schemas = {
					{
						fileMatch = { "tsconfig.json" },
						url = "https://json.schemastore.org/tsconfig",
					},
				},
				validate = { enable = false },
			},
		},
	},
	jdtls = {
		cmd = {
			"jdtls",
			"-data",
			data_path .. "/jdtls-workspaces/" .. vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t"),
			"--jvm-arg=-javaagent:" .. mason_packages_path .. "/jdtls/lombok.jar",
		},
	},
	html = {},
	basedpyright = {
		settings = {
			basedpyright = {
				typeCheckingMode = "off",
			},
		},
	},
	rust_analyzer = {
		settings = {
			["rust-analyzer"] = {
				diagnostics = {
					enable = true,
					experimental = {
						enable = true,
					},
				},
			},
		},
	},
	bashls = {
		filetypes = { "sh", "bash", "zsh" },
	},
	lua_ls = {
		settings = {
			Lua = {
				telemetry = {
					enable = false,
				},
				diagnostics = {
					globals = {
						"vim",
					},
				},
				workspace = {
					library = vim.api.nvim_get_runtime_file("", true),
					checkThirdParty = false,
				},
			},
		},
	},
	dartls = {
		filetypes = { "dart" },
	},
	vue_ls = {
		filetypes = {
			"vue",
		},
		init_options = {
			typescript = {
				tsdk = mason_packages_path .. "/vue-language-server/node_modules/typescript/lib",
			},
			vue = {
				hybridMode = false,
			},
		},
	},
	slint_lsp = {},
}
