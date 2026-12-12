-- Açık dosyalar arasında geçiş
vim.keymap.set("n", "<Tab>", "<cmd>bnext<cr>", {
  silent = true,
  desc = "Sonraki açık dosya",
})

vim.keymap.set("n", "<S-Tab>", "<cmd>bprevious<cr>", {
  silent = true,
  desc = "Önceki açık dosya",
})

-- Ekranı bölme
vim.keymap.set("n", "<leader>sv", "<C-w>v", {
  silent = true,
  desc = "Dikey ekran böl",
})

vim.keymap.set("n", "<leader>sh", "<C-w>s", {
  silent = true,
  desc = "Yatay ekran böl",
})

vim.keymap.set("n", "<leader>sx", "<C-w>c", {
  silent = true,
  desc = "Aktif ekran bölümünü kapat",
})

vim.keymap.set("n", "<leader>se", "<C-w>=", {
  silent = true,
  desc = "Ekran bölümlerini eşitle",
})

-- Bölümler arasında geçiş
vim.keymap.set("n", "<C-h>", "<C-w>h", { silent = true, desc = "Sol bölüme geç" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { silent = true, desc = "Alt bölüme geç" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { silent = true, desc = "Üst bölüme geç" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { silent = true, desc = "Sağ bölüme geç" })

-- Shift + Enter ile dosyayı formatla
vim.keymap.set("n", "<S-CR>", function()
  vim.lsp.buf.format({ async = true })
end, {
  desc = "Dosyayı formatla",
})

-- F5 ile dosyayı formatla
vim.keymap.set("n", "<F5>", function()
  vim.lsp.buf.format({ async = false })
end, {
  desc = "Dosyayı formatla",
})

-- F5 ile tüm dosyanın girintisini/hizasını düzelt
vim.keymap.set("n", "<F5>", function()
  local view = vim.fn.winsaveview()

  vim.cmd("normal! gg=G")

  vim.fn.winrestview(view)
end, {
  desc = "Tüm dosyayı hizala",
})

-- F5 ile Prettier formatlama
vim.keymap.set("n", "<F5>", function()
  vim.cmd("write")

  local file = vim.fn.expand("%:p")
  local output = vim.fn.system({ "prettier", "--write", file })

  if vim.v.shell_error ~= 0 then
    vim.notify("Prettier hatası:\n" .. output, vim.log.levels.ERROR)
    return
  end

  vim.cmd("edit!")
  vim.notify("Prettier ile formatlandı")
end, {
  desc = "Prettier ile dosyayı formatla",
})
