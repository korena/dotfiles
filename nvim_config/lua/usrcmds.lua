-- Toggle inline diagnostics
vim.api.nvim_create_user_command("ToggleDiagnostics",
function ()
  vim.diagnostic.config({ virtual_text = not vim.diagnostic.config().virtual_text})
end,
{}
)

-- Remove trailing whitespace
vim.api.nvim_create_user_command("RemoveTrailingWhitespace",
function ()
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  local modified_lines = {}
  for _, line in ipairs(lines) do
    -- Remove trailing whitespace and empty lines with only whitespace
    local modified_line = line:match("^(%s*)%s*$") and "" or line:match("^(.*%S)%s*$") or line
    table.insert(modified_lines, modified_line)
  end
  vim.api.nvim_buf_set_lines(0, 0, -1, false, modified_lines)
end,
{}
)


