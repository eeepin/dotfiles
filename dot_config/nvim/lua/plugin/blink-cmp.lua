vim.pack.add({ { src= "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") } })
require('blink.cmp').setup({
    completion = {
      menu = {
        -- don't show the menu automatically
        auto_show = false,
      },
      documentation = {
        -- don't show documentation automatically
        auto_show = false,
      },
      ghost_text = {
        -- don't display the preview text
        -- enabled = vim.g.ai_cmp
        enabled = false,
      },
      list = {
        selection = {
          preselect = false,
          auto_insert = true,
        },
      },
    },
    keymap = {
      preset = "enter",
      ["<Tab>"] = { "select_next", "fallback" },
      ["<S-Tab>"] = { "select_prev", "fallback" },
      ['<C-k>'] = { 'show_signature', 'hide_signature', 'fallback' },
      ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
      ["<C-y>"] = { "select_and_accept" },
      ["<C-l>"] = {
        "snippet_forward",
        function()
          local row, col = unpack(
            vim.api.nvim_win_get_cursor(0)
          )
          local line = vim.api.nvim_get_current_line()
          local pos = line:find("[%)%]%}\"']", col + 1)
          if pos then
            vim.api.nvim_win_set_cursor(0, { row, pos })
            return true
          end
        end,
        "fallback",
      },
      ["<C-h>"] = {
        "snippet_backward",
        "fallback",
      },
    },
})
