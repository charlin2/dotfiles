-- Run Claude in a separate terminal and connect with /ide.
-- The plugin only provides the server + send/diff commands, no in-editor terminal.
return {
  "coder/claudecode.nvim",
  opts = {
    terminal = { provider = "none" },
  },
  keys = {
    -- terminal keymaps from the LazyVim extra do nothing without an in-editor terminal
    { "<leader>ac", false },
    { "<leader>af", false },
    { "<leader>ar", false },
    { "<leader>aC", false },
  },
}
