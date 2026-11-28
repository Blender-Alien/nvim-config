vim.o.clipboard = "unnamedplus"
vim.o.wrap = true
vim.o.mouse = ""
vim.o.autoindent = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.expandtab = true
vim.o.smartindent = true
vim.o.cursorline = true

-- This is is good for relative line jumping and leaves more screen space,
-- when you are at like line 5000 
vim.o.relativenumber = true
vim.wo.number = false


vim.diagnostic.config({
    virtual_text = false,
    signs = false,
    underline = true, -- This still leaves a mark, without being annoying
})
