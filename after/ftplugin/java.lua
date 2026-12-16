local jdtls = require("jdtls")
local navic = require("nvim-navic")
local mason = vim.fn.stdpath("data") .. "/mason"
local packages = mason .. "/packages"

local home = os.getenv("HOME")
local formatter_path = home .. "/.local/share/formatter"
local java_formatter = "file://" .. vim.fn.expand(formatter_path .. "/eclipse-java-google-style.xml")
local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
local workspace_dir = vim.fn.stdpath("cache") .. "/jdtls/workspace/" .. project_name

local root_dir = vim.fs.root(0, { "gradlew", "mvnw", "pom.xml", "build.gradle", "build.gradle.kts", ".git" })
if not root_dir then
	return
end

local bundles = {}

-- java-debug-adapter
vim.list_extend(
	bundles,
	vim.fn.glob(packages .. "/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar", true, true)
)

-- java-test
local excluded = {
	["com.microsoft.java.test.runner-jar-with-dependencies.jar"] = true,
	["jacocoagent.jar"] = true,
}
for _, jar in ipairs(vim.fn.glob(packages .. "/java-test/extension/server/*.jar", true, true)) do
	if not excluded[vim.fs.basename(jar)] then
		table.insert(bundles, jar)
	end
end

--capabilities
local capabilities = vim.lsp.protocol.make_client_capabilities()

-- blink.cmp
local ok_blink, blink = pcall(require, "blink.cmp")
if ok_blink then
	capabilities = blink.get_lsp_capabilities(capabilities)
end

--extended-client-capabilities
local extendedClientCapabilities = vim.deepcopy(jdtls.extendedClientCapabilities)
extendedClientCapabilities.resolveAdditionalTextEditsSupport = true

local config = {
	cmd = {
		"jdtls",
		"data",
		workspace_dir,
		"--jvm-arg=-javaagent:" .. mason .. "/share/jdtls/lombok.jar",
	},
	root_dir = root_dir,
	capabilities = capabilities,
	init_options = {
		bundles = bundles,
		extendedClientCapabilities = extendedClientCapabilities,
	},
	settings = {
		java = {
			cleanup = {
				actionOnSave = {
					"addFinalModifier",
					"stringConcatToTextBlock",
					"invertEquals",
				},
			},
			codeGeneration = {
				useBlocks = true,
				toString = {
					template = "${object.className}{${member.name()}=${member.value}, ${otherMembers}}",
				},
			},
			completion = {
				enabled = true,
				guessMethodArguments = true,
				postfix = {
					enabled = true,
				},
				favoriteStaticMembers = {
					"org.hamcrest.MatcherAssert.assertThat",
					"org.hamcrest.Matchers.*",
					"org.hamcrest.CoreMatchers.*",
					"org.junit.jupiter.api.Assertions.*",
					"java.util.Objects.requireNonNull",
					"java.util.Objects.requireNonNullElse",
					"org.mockito.Mockito.*",
				},
			},
			contentProvider = { preferred = "fernflower" },
			eclipse = {
				downloadSources = true,
			},
			format = {
				enabled = true,
				url = java_formatter,
				profile = "GoogleStyle",
			},
			implementationsCodeLens = {
				enabled = true,
			},
			implementationCodeLens = "all",
			inlayHints = {
				parameterNames = {
					enabled = "all",
				},
			},
			maven = {
				downloadSources = true,
			},
			referencesCodeLens = { enabled = true },
			references = {
				includeAccessors = true,
				includeDecompiledSources = true,
			},
			saveActions = {
				organizeImports = true,
				cleanup = true,
			},
			signatureHelp = { enabled = true },
			sources = {
				organizeImports = {
					starThreshold = 9999,
					staticStarThreshold = 9999,
				},
			},
			symbols = {
				includeSourceMethodDeclarations = true,
			},
		},
	},
	on_attach = function(client, bufnr)
		-- Registers the "java" DAP adapter; must run after the client attaches
		jdtls.setup_dap({ hotcodereplace = "auto" })
		-- Auto-discovers main classes and creates DAP launch configs
		require("jdtls.dap").setup_dap_main_class_configs()

		if client:supports_method("textDocument/inlayHint") then
			vim.lsp.inlay_hint.enable(true)
		end

		if client.server_capabilities.documentSymbolProvider then
			navic.attach(client, bufnr)
		end

		local map = function(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
		end
		map("<leader>tc", jdtls.test_class, "Java: test class")
		map("<leader>tm", jdtls.test_nearest_method, "Java: test nearest method")
	end,
}

jdtls.start_or_attach(config)
