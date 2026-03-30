vim.api.nvim_create_user_command("EvalInlineLua", function()
  require("eval-inline-lua-block").eval_at_cursor()
end, { desc = "Evaluate {{lua:...}} block at cursor" })
