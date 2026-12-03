---@type vim.lsp.Config
return {
  cmd = { 'tinymist' },
  filetypes = { 'typst' },
  settings = {
    -- tinymist ships typstyle; without this it doesn't format at all
    formatterMode = 'typstyle',
  },
  on_attach = function(client, bufnr)
    -- live preview of the buffer (updates as you type, click-to-jump both ways),
    -- opened in the default browser
    vim.api.nvim_buf_create_user_command(bufnr, 'LspTinymistPreview', function()
      client:exec_cmd({ title = 'preview', command = 'tinymist.startDefaultPreview', arguments = {} },
        { bufnr = bufnr })
    end, { desc = 'Open a live preview in the browser' })
  end,
}
