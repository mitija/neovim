vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = "Window left" })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = "Window down" })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = "Window up" })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = "Window right" })
vim.keymap.set('n', '<leader>bn', ':bnext<CR>', { silent = true, desc = "Next buffer" })
vim.keymap.set('n', '<leader>bp', ':bprevious<CR>', { silent = true, desc = "Previous buffer" })
vim.keymap.set('n', '<leader>bd', ':bdelete<CR>', { silent = true, desc = "Delete buffer" })

local function follow_markdown_link()
  local line = vim.fn.getline('.')
  local link = line:match('%[.-%]%((.-)%)') or line:match('%[%[(.-)%]%]')
  if not link then return end
  local target, anchor = link:match('^(.-)#(.+)$')
  if not target then target = link end
  if target == '' and not anchor then return end
  if target ~= '' then
    if not target:match('%.md$') then target = target .. '.md' end
    if vim.fn.filereadable(target) ~= 1 then
      vim.notify('File not found: ' .. target, vim.log.levels.WARN)
      return
    end
    local winid = vim.fn.win_getid()
    local bufnr = vim.fn.bufnr('%')
    local lnum = vim.fn.line('.')
    local col = vim.fn.col('.')
    local stack = vim.fn.gettagstack(winid)
    local items = stack.items or {}
    table.insert(items, { bufnr = bufnr, from = { bufnr, lnum, col, 0 } })
    vim.fn.settagstack(winid, { items = items, curidx = #items + 1 })
    vim.cmd('edit ' .. vim.fn.fnameescape(target))
  end
  if anchor then
    local slug = anchor:lower():gsub('%s+', '-'):gsub('[^%w%-]', '')
    vim.cmd('keepjumps 1')
    local found = vim.fn.search('^#+ .*' .. vim.fn.escape(slug, '/'), 'wc')
    if found == 0 then
      found = vim.fn.search(vim.fn.escape(anchor, '/'), 'wc')
    end
    if found == 0 then
      vim.notify('Anchor not found: ' .. anchor, vim.log.levels.WARN)
    end
  end
end

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'markdown',
  callback = function()
    vim.keymap.set('n', 'gf', follow_markdown_link, { buffer = true, desc = "Follow markdown link" })
  end,
})
