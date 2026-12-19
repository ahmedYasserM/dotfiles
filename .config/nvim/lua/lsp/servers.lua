-- LSP server configurations
local capabilities = require("blink.cmp").get_lsp_capabilities()
local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
vim.env.PATH = mason_bin .. ":" .. vim.env.PATH

-- Note: These servers must be installed via Mason
-- Install with :MasonInstall servername
-- or by running: :Mason and selecting servers to install

local servers = {
  pyright = {
    settings = {
      python = {
        analysis = {
          autoSearchPaths = true,
          useLibraryCodeForTypes = true,
          diagnosticMode = "openFilesOnly",
        },
      },
    },
  },

  yamlls = {
    settings = {
      yaml = {
        schemaStore = {
          enable = true,
        },
        validate = true,
        completion = true,
        hover = true,
        schemas = {
          ["https://raw.githubusercontent.com/microsoft/azure-pipelines-vscode/master/service-schema.json"] = {
            "/azure-pipeline*.y*l",
            "/*.azure*",
            "Azure-Pipelines/**/*.y*l",
            "Pipelines/*.y*l",
            ".azure-pipelines/**/*.y*l",
          },
        },
      },
    },
  },

  jsonls = {
    settings = {
      json = {
        schemaDownload = {
          enable = true,
        },
        validate = {
          enable = true,
        },
      },
    },
  },

  -- TypeScript/JavaScript (includes React, JSX, TSX support)
  tsserver = {
    cmd = { mason_bin .. "/typescript-language-server", "--stdio" },
    filetypes = { "typescript", "typescriptreact", "typescript.tsx", "javascript", "javascriptreact" },
    root_dir = vim.fs.dirname(vim.fs.find({ "tsconfig.json", "package.json" }, { upward = true })[1]),
    init_options = {
      preferences = {
        quotePreference = "single",
        importModuleSpecifierPreference = "relative",
        disableSuggestions = false,
      },
    },
  },
  tailwindcss = {
    settings = {
      tailwindCSS = {
        classAttributes = { "class", "className", "ngClass" },
        lint = {
          cssConflict = "warning",
          invalidApply = "error",
          invalidConfigPath = "error",
          invalidTailwindDirective = "error",
          invalidScreen = "error",
        },
        validate = true,
      },
    },
  },
  rust_analyzer = {
    cmd = { mason_bin .. "/rust-analyzer" },
    settings = {
      ["rust-analyzer"] = {
        check = {
          command = "clippy",
        },
        cargo = {
          buildScripts = {
            enable = true,
          },
        },
        procMacro = {
          enable = true,
        },
        diagnostics = {
          experimental = {
            enable = true,
          },
        },
      },
    },
  },

  lua_ls = {
    settings = {
      Lua = {
        runtime = {
          version = "LuaJIT",
          path = vim.split(package.path, ";"),
        },
        diagnostics = {
          globals = { "vim", "M" },  -- vim for Neovim API, M for module tables
        },
        workspace = {
          library = {
            [vim.fn.expand("$VIMRUNTIME/lua")] = true,
            [vim.fn.expand("$VIMRUNTIME/lua/vim/lsp")] = true,
            [vim.fn.stdpath("config")] = true,  -- Your nvim config directory
          },
          maxPreload = 100000,
          preloadFileSize = 10000,
        },
        telemetry = {
          enable = false,  -- Disable telemetry for privacy
        },
      },
    },
  },

  zls = {
    cmd = { mason_bin .. "/zls" },
    filetypes = { "zig", "zir" },
    root_markers = { "build.zig", "build.zig.zon", "zls.json", ".git" },
    settings = {
      zls = {
        enable_build_on_save = true,
        build_on_save_step = "check",
        enable_snippets = true,
        enable_argument_placeholders = true,
        warn_style = true,
        highlight_global_var_declarations = true,
        inlay_hints_show_builtin = true,
        inlay_hints_exclude_single_argument = true,
        semantic_tokens = "partial",
        inlay_hints_show_variable_type_hints = true,
        inlay_hints_show_parameter_name = true,
      },
    },
  },
}

for server, config in pairs(servers) do
  config.capabilities = capabilities
  vim.lsp.config(server, config)
end

vim.lsp.enable(vim.tbl_keys(servers))
