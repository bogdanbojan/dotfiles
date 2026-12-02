local mermaid_zoom = 2 -- raise for bigger diagrams

require("snacks").setup({
    image = {
        enabled = true,
        doc = {
            enabled = true,
            inline = true,
            float = true,
            max_width = 120,
            max_height = 50,
        },
        convert = {
            mermaid = function()
                local theme = vim.o.background == "light" and "neutral" or "dark"
                return {
                    "-i", "{src}", "-o", "{file}",
                    "-b", "transparent", "-t", theme,
                    "-s", tostring((Snacks.image.terminal.size().scale or 1) * mermaid_zoom),
                }
            end,
        },
    },
})

local hover_open = false
vim.keymap.set("n", "<leader>mi", function()
    if hover_open then
        Snacks.image.doc.hover_close()
        hover_open = false
    else
        Snacks.image.hover()
        hover_open = true
    end
end, { desc = "Image hover (toggle)" })

-- the float also closes by itself when the cursor moves; keep our flag in sync
vim.api.nvim_create_autocmd({ "CursorMoved", "ModeChanged", "BufLeave" }, {
    callback = function() hover_open = false end,
})
