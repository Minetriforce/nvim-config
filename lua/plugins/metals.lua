return {
    {
        "scalameta/nvim-metals",
        dependencies = { "nvim-lua/plenary.nvim" },
        ft = { "scala", "sbt" }, -- pas "java" : jdtls s'en occupe déjà
        opts = function()
            local metals_config = require("metals").bare_config()
            metals_config.settings = {
                showImplicitArguments = true,
            }
            metals_config.init_options.statusBarProvider = "off"

            -- Seulement si tu utilises nvim-cmp :
            -- metals_config.capabilities = require("cmp_nvim_lsp").default_capabilities()

            return metals_config
        end,
        config = function(self, metals_config)
            local group = vim.api.nvim_create_augroup("nvim-metals", { clear = true })
            vim.api.nvim_create_autocmd("FileType", {
                pattern = self.ft,
                callback = function()
                    require("metals").initialize_or_attach(metals_config)
                end,
                group = group,
            })
        end,
    },
}
