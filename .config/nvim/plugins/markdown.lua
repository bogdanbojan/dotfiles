local markdown = require("render-markdown")

markdown.setup({
    enabled = false,
    file_types = { "markdown", "codecompanion" },
    code = {
        -- snacks.image overlays mermaid diagrams on these lines
        disable = { "mermaid" },
    },
})

vim.keymap.set("n", "<leader>mr", function() markdown.buf_toggle() end )
