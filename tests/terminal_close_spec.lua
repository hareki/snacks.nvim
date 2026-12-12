---@module "luassert"

local terminal = require("snacks.terminal")

describe("terminal TermClose", function()
  it("reports no error when the buffer of a running job is deleted", function()
    local errors = {}
    local notify_error = Snacks.notify.error
    Snacks.notify.error = function(msg)
      errors[#errors + 1] = msg
    end

    -- A list cmd starts no shell
    local term = terminal.open({ "sleep", "100" })
    vim.api.nvim_buf_delete(assert(term.buf), { force = true })
    vim.wait(200, function()
      return #errors > 0
    end)
    Snacks.notify.error = notify_error

    assert.are.same({}, errors)
  end)
end)
