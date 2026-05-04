return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local languages = { "lua", "javascript", "ruby" }

    require("nvim-treesitter").setup()

    if vim.fn.executable("tree-sitter") == 1 then
      require("nvim-treesitter").install(languages)
    end

    vim.api.nvim_create_autocmd("FileType", {
      pattern = languages,
      callback = function()
        local ok = pcall(vim.treesitter.start)

        if ok then
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
