return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main', -- 'master' is archived and breaks on Neovim 0.12
  lazy = false,
  build = ':TSUpdate',
  config = function()
    -- Neovim maps .v to V-lang by default
    vim.filetype.add({ extension = { v = 'verilog' } })

    local parsers = { "lua", "systemverilog", "vhdl" }
    require('nvim-treesitter').install(parsers)

    -- The systemverilog parser covers plain Verilog too
    vim.treesitter.language.register('systemverilog', { 'verilog', 'systemverilog' })

    vim.api.nvim_create_autocmd('FileType', {
      pattern = { 'lua', 'verilog', 'systemverilog', 'vhdl' },
      callback = function()
        if pcall(vim.treesitter.start) then
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end
}
