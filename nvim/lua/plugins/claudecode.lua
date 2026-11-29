-- Run Claude in a separate terminal and connect with /ide.
-- The plugin only provides the server + send/diff commands, no in-editor terminal.
return {
  "coder/claudecode.nvim",
  -- the extra only loads on keypress; load at startup so the server is up for /ide
  lazy = false,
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
