return {
  "yetone/avante.nvim",
  opts = {
    provider = "ollama",
    -- default_model = "gpt-oss:latest",

    providers = {
      ollama = {
        endpoint = "http://127.0.0.1:11434", -- Note that there is no /v1 at the end.
        model = "gpt-oss:latest",
        -- models = {
        --   ["gpt-oss"] = "gpt-oss:latest",
        --   ["qwen3"] = "qwen3:14b",
        -- },
      },
    },
    selection = {
      hint_display = "none",
    },
    behaviour = {
      auto_set_keymaps = false,
    },
  },
}
