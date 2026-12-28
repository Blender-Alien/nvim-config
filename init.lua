-- CORE MODULES
require "core.options"
require "core.keymaps"

-- LAZY PLUGIN LOADER
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
	local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath}
	if vim.v.shell_error ~= 0 then
		error('Error cloning lazy.nvim:\n' .. out)
	end
end
vim.opt.rtp:prepend(lazypath)

require ('lazy').setup({
    require "plugins.telescope",
    require "plugins.gitsigns",
    require "plugins.indent-signs",
    require "plugins.misc",
    require "plugins.trouble",
    require "plugins.autocomplete",
    require "plugins.lsp"
})

vim.opt.guicursor = "i-c:block-Cursor"
vim.opt.guicursor = "r:hor20-Cursor"

require "plugins.colortheme"
