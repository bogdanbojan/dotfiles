local harpoon = require("harpoon")

harpoon:setup()

-- vim.keymap.set("n", "<leader>H", function() harpoon:list():prepend() end)
-- vim.keymap.set("n", "<leader>h", function() harpoon:list():add() end)
vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end)
vim.keymap.set("n", "<leader>A", function() harpoon:list():prepend() end)

-- vim.keymap.set("n", "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)
vim.keymap.set("n", "<C-e>", function()
	harpoon.ui:toggle_quick_menu(harpoon:list(), {
		border = "single",
		title = "",
	})
end)
-- vim.keymap.set("n", "<C-q>", function() harpoon:list():select(1) end)
-- vim.keymap.set("n", "<C-t>", function() harpoon:list():select(2) end)
-- vim.keymap.set("n", "<C-n>", function() harpoon:list():select(3) end)
-- vim.keymap.set("n", "<C-s>", function() harpoon:list():select(4) end)

-- Option + q/w/e/r/a/s/d/f -> harpoon slots 1-8
for i, key in ipairs({ "q", "w", "e", "r", "a", "s", "d", "f" }) do
	vim.keymap.set("n", "<M-" .. key .. ">", function() harpoon:list():select(i) end,
		{ desc = "Harpoon select " .. i })
end
vim.keymap.set("n", "<leader><C-q>", function() harpoon:list():replace_at(1) end)
vim.keymap.set("n", "<leader><C-t>", function() harpoon:list():replace_at(2) end)
vim.keymap.set("n", "<leader><C-n>", function() harpoon:list():replace_at(3) end)
vim.keymap.set("n", "<leader><C-s>", function() harpoon:list():replace_at(4) end)
