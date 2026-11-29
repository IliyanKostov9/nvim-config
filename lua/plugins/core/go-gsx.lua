return {
  {
    "grindlemire/go-tui",
    init = function()
      vim.filetype.add { extension = { gsx = "gsx" } }
      vim.opt.rtp:prepend(vim.fn.stdpath("data") .. "/lazy/go-tui/editor/nvim")
    end,
    config = function()
      local cmdOutput = vim.fn.system { "go", "tool", "tui" }

      if string.find(cmdOutput, "no such tool") then
        vim.notify("tui is not installed in go via 'tool'!\nPlease run go get -tool github.com@...")
      end

      require("gsx").setup {
        lsp = {
          enabled = true,
          cmd = { "go", "tool", "tui", "lsp" },
          log = "/tmp/gsx-lsp.log",
        },
      }
    end,
    ft = "gsx",
  },
}
