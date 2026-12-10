vim.api.nvim_create_autocmd({ 'BufReadPre', 'BufNewFile' }, {
  callback = function(args)
    local dir = vim.fs.dirname(vim.fs.abspath(args.file))
    local res = vim.system({ 'direnv', 'export', 'json' }, { cwd = dir, text = true }):wait()
    if res.code ~= 0 or res.stdout == '' then return end
    for name, value in pairs(vim.json.decode(res.stdout)) do
      vim.env[name] = value ~= vim.NIL and value or nil
    end
  end,
})
