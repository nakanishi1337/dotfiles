-- Workaround: on Neovim 0.13, `vim.opt.diffopt:get()` returns a map, and
-- AstroNvim's `vim.list_extend(vim.opt.diffopt:get(), {...})` produces a mixed
-- table that cannot be assigned, which aborts astrocore's setup (and with it
-- the colorscheme). Set diffopt as a plain string instead.
---@type LazySpec
return {
  "AstroNvim/astrocore",
  opts = function(_, opts)
    opts.options = opts.options or {}
    opts.options.opt = opts.options.opt or {}
    opts.options.opt.diffopt =
      "internal,filler,closeoff,indent-heuristic,inline:char,algorithm:histogram,linematch:60"
  end,
}
