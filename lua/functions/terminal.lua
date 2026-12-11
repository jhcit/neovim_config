local terminals = {}

-- Öppna en ny numrerad terminal längst ner
function terminals.open(cmd)
  vim.cmd("botright 12new")
  vim.fn.termopen(cmd or vim.o.shell)
  local buf = vim.api.nvim_get_current_buf()

  table.insert(terminals, buf)
  local num = #terminals

  pcall(vim.api.nvim_buf_set_name, buf, "Terminal #" .. num)
  vim.cmd("startinsert")
  return num
end

-- Stäng en specifik terminal via dess nummer (eller fråga användaren om nummer saknas)
function terminals.close(num)
  local function delete_term(target_num)
    local buf = terminals[target_num]
    if not buf then
      vim.notify("Hittade ingen terminal #" .. tostring(target_num), vim.log.levels.WARN)
      return
    end

    if vim.api.nvim_buf_is_valid(buf) then
      vim.api.nvim_buf_delete(buf, { force = true })
      vim.notify("Stängde Terminal #" .. target_num, vim.log.levels.INFO)
    end
    terminals[target_num] = nil
  end

  if num then
    delete_term(num)
  else
    vim.ui.input({ prompt = "Stäng terminal nummer: " }, function(input)
      local parsed = tonumber(input)
      if parsed then
        delete_term(parsed)
      end
    end)
  end
end

-- Stäng alla öppna terminaler som skapats via modulen
function terminals.close_all()
  local count = 0
  for num, buf in pairs(terminals) do
    if vim.api.nvim_buf_is_valid(buf) then
      vim.api.nvim_buf_delete(buf, { force = true })
      count = count + 1
    end
    terminals[num] = nil
  end
  vim.notify("Stängde " .. count .. " terminal(er)", vim.log.levels.INFO)
end

return terminals

