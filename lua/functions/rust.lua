local M = {}

---@param args? string Valfritt argument till cargo clippy (t.ex. "--all-targets")
function M.run_clippy(args)
  local cmd = { "cargo", "clippy", "--message-format=short" }

  if args and args ~= "" then
    vim.list_extend(cmd, vim.split(args, "%s+"))
  end

  vim.notify("Running cargo clippy...", vim.log.levels.INFO)

  vim.system(cmd, { text = true }, function(result)
    vim.schedule(function()
      local output = (result.stdout or "") .. "\n" .. (result.stderr or "")
      local lines = vim.split(output, "\n", { trimempty = true })

      if result.code == 0 and #lines == 0 then
        vim.notify("Clippy done!", vim.log.levels.INFO)
        vim.fn.setqflist({}, "r")
        return
      end

      vim.fn.setqflist({}, "r", {
        title = "Cargo Clippy",
        lines = lines,
      })
      vim.cmd("copen")
    end)
  end)
end

function M.run_cargo(args)
  local cmd = { "cargo" }

  if args and args ~= "" then
    vim.list_extend(cmd, vim.split(args, "%s+"))
  end

  vim.notify("Running cargo ....", vim.log.levels.INFO)

  vim.system(cmd, { text = true }, function(result)
    vim.schedule(function()
      local output = (result.stdout or "") .. "\n" .. (result.stderr or "")
      local lines = vim.split(output, "\n", { trimempty = true })

      if result.code == 0 and #lines == 0 then
        vim.notify("Cargo done!", vim.log.levels.INFO)
        vim.fn.setqflist({}, "r")
        return
      end

      vim.fn.setqflist({}, "r", {
        title = "Cargo",
        lines = lines,
      })
      vim.cmd("copen")
    end)
  end)
end

return M

