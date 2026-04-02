return {
  "nvim-java/nvim-java",
  config = false,
  dependencies = {
    {
      "neovim/nvim-lspconfig",
      opts = {
        servers = {
          jdtls = {
            -- Your custom jdtls settings goes here
            settings = {
              java = {
                configuration = {
                  runtimes = {
                    {
                      name = "JavaSE-25",
                      path = "$HOME/.sdkman/candidates/java/25.0.2-tem",
                      default = true,
                    },
                  },
                },
              },
            },
          },
        },
        setup = {
          jdtls = function()
            require("java").setup({
              -- Your custom nvim-java configuration goes here
              jdk = {
                auto_install = false,
              },
            })
          end,
        },
      },
    },
  },
}
