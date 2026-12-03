---@type vim.lsp.Config
return {
  cmd = { 'tinymist' },
  filetypes = { 'typst' },
  settings = {
    formatterMode = 'typstyle',
    preview = {
      browsing = {
        args = { '--data-plane-host=127.0.0.1:0', '--invert-colors=never' },
      },
    },
  },
  on_attach = function(client, bufnr)
    vim.api.nvim_buf_create_user_command(bufnr, 'LspTinymistPreview', function()
      client:exec_cmd({ title = 'preview', command = 'tinymist.startDefaultPreview', arguments = {} },
        { bufnr = bufnr }, function(err, res)
          if err then return vim.notify('Preview failed: ' .. err.message, vim.log.levels.ERROR) end
          vim.system({ 'librewolf', '--new-window', 'http://' .. res.staticServerAddr }, { detach = true })
        end)
    end, { desc = 'Open a live preview in a new browser window' })
  end,
}
